From: "chocoblocko9" <chocoblocko9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tuicr: init at 0.18.0
Date: Thu, 25 Jun 2026 19:18:46 +0000
Message-ID: <535364.rc3477054435@nixpkgs.nixlore.dev>
In-Reply-To: <535364.patch.6ca6c80d7ff8@nixpkgs.nixlore.dev>
References: <535364@nixpkgs.nixlore.dev> <535364.patch.6ca6c80d7ff8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535364#discussion_r3477054435
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuicr/package.nix b/pkgs/by-name/tu/tuicr/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  git,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "tuicr";
> +  version = "0.18.0";
> +

```suggestion

__structuredAttrs = true;

```
mandatory for new packages, its why ur CI is failing
