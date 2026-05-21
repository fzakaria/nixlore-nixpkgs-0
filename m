From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustfs: init at 1.0.0-beta.3
Date: Thu, 21 May 2026 11:58:16 +0000
Message-ID: <522627.rc3280952717@nixpkgs.nixlore.dev>
In-Reply-To: <522627.patch.b311ef929bb1@nixpkgs.nixlore.dev>
References: <522627@nixpkgs.nixlore.dev> <522627.patch.b311ef929bb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522627#discussion_r3280952717
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustfs/package.nix b/pkgs/by-name/ru/rustfs/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "rustfs";
> +  version = "1.0.0-beta.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "rustfs";
> +    repo = "rustfs";
> +    rev = version;

```suggestion
    tag = finalAttrs.version;
```
