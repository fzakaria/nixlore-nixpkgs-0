From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-secret-bridge: init at 0.1.0
Date: Wed, 13 May 2026 15:44:25 +0000
Message-ID: <519627.rc3235581745@nixpkgs.nixlore.dev>
In-Reply-To: <519627.patch.c438390efaf5@nixpkgs.nixlore.dev>
References: <519627@nixpkgs.nixlore.dev> <519627.patch.c438390efaf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519627#discussion_r3235581745
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-secret-bridge/package.nix b/pkgs/by-name/ni/nix-secret-bridge/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "nix-secret-bridge";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Mutasem-mk4";
> +    repo = "nix-secret-bridge";
> +    rev = "v${version}";

```suggestion
    tag= "v${finalAttrs.version}";
```
