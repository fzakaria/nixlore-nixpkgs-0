From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunk: init at 0.16.0
Date: Sun, 14 Jun 2026 21:12:57 +0000
Message-ID: <517626.rc3410257667@nixpkgs.nixlore.dev>
In-Reply-To: <517626.patch.a88f61cda9c8@nixpkgs.nixlore.dev>
References: <517626@nixpkgs.nixlore.dev> <517626.patch.a88f61cda9c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517626#discussion_r3410257667
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hunk/package.nix b/pkgs/by-name/hu/hunk/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +
> +      runHook postInstall
> +    '';
> +
> +    dontFixup = true;
> +
> +    outputHash = "sha256-GRmYLvKSBIJcA8O6drg55JeI5li76JCD3xibVFReDfM=";
> +    outputHashAlgo = "sha256";

```suggestion
```
