From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii: 6.4.22 -> 6.5.9
Date: Sun, 22 Mar 2026 17:58:22 +0000
Message-ID: <496916.rc2971845431@nixpkgs.nixlore.dev>
In-Reply-To: <496916.patch.20a971a14bfe@nixpkgs.nixlore.dev>
References: <496916@nixpkgs.nixlore.dev> <496916.patch.20a971a14bfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496916#discussion_r2971845431
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
> @@ -5,44 +5,45 @@
> [...]
>      repo = "firefly-iii";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-i20D0/z6GA7pZYrWvRJ8tUlptNI5Cl/e9UY0hKg9SP8=";
> +    hash = "sha256-toTDJliOFu5p/1kHCGPce9fTpPZpgUnMbeDmvcOh2Qk=";
>    };
>  
> -  buildInputs = [ php84 ];
> +  buildInputs = [ php' ];

```suggestion
  buildInputs = [ php ];
```
