From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igf: init at 1.1.2
Date: Wed, 15 Apr 2026 12:25:10 +0000
Message-ID: <504271.rc3086394467@nixpkgs.nixlore.dev>
In-Reply-To: <504271.patch.40eb3c1e665f@nixpkgs.nixlore.dev>
References: <504271@nixpkgs.nixlore.dev> <504271.patch.40eb3c1e665f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504271#discussion_r3086394467
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/igf/package.nix b/pkgs/by-name/ig/igf/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +      drizzle \
> +      externals \
> +      gui \
> +      skills \
> +      "$packageOut/"
> +    install -Dm644 LICENSE "$packageOut/LICENSE"
> +    install -Dm644 README.md "$packageOut/README.md"
> +    install -Dm644 package.json "$packageOut/package.json"

```suggestion
    install -Dm444 LICENSE "$packageOut/LICENSE"
    install -Dm444 README.md "$packageOut/README.md"
    install -Dm444 package.json "$packageOut/package.json"
```
