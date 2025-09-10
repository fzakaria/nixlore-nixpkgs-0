From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nuspell: move to by-name, add withDict wrapper, finalAttrs
Date: Wed, 10 Sep 2025 16:26:10 +0000
Message-ID: <438731.rc2337283509@nixpkgs.nixlore.dev>
In-Reply-To: <438731@nixpkgs.nixlore.dev>
References: <438731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438731#discussion_r2337283509
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuspell/package.nix b/pkgs/by-name/nu/nuspell/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "nuspell";
> +  version = "5.1.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "nuspell";
> +    repo = "nuspell";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
