From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustcast: init at 0.5.6
Date: Sat, 31 Jan 2026 10:45:19 +0000
Message-ID: <484859.rc2749381931@nixpkgs.nixlore.dev>
In-Reply-To: <484859.patch.9070363bfc88@nixpkgs.nixlore.dev>
References: <484859@nixpkgs.nixlore.dev> <484859.patch.9070363bfc88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484859#discussion_r2749381931
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustcast/package.nix b/pkgs/by-name/ru/rustcast/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "rustcast";
> +  version = "0.5.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "unsecretised";
> +    repo = "rustcast";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```

Using `tag` seems to be the norm now.
