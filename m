From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icesprog: init 1.1b
Date: Mon, 20 Oct 2025 03:10:09 +0000
Message-ID: <453669.rc2443725462@nixpkgs.nixlore.dev>
In-Reply-To: <453669.patch.beceaec1c104@nixpkgs.nixlore.dev>
References: <453669@nixpkgs.nixlore.dev> <453669.patch.beceaec1c104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453669#discussion_r2443725462
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icesprog/package.nix b/pkgs/by-name/ic/icesprog/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "icesprog";
> +  version = "1.1b";
> +
> +  src = fetchFromGitHub {
> +    owner = "wuxx";
> +    repo = "icesugar";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
