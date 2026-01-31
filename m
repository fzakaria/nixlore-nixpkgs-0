From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttypr: init at 0.3.6
Date: Sat, 31 Jan 2026 22:43:18 +0000
Message-ID: <429490.rc2750135062@nixpkgs.nixlore.dev>
In-Reply-To: <429490.patch.b82c71232702@nixpkgs.nixlore.dev>
References: <429490@nixpkgs.nixlore.dev> <429490.patch.b82c71232702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429490#discussion_r2750135062
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/ttypr/package.nix b/pkgs/by-name/tt/ttypr/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "ttypr";
> +  version = "0-unstable-2025-07-29";
> +
> +  src = fetchFromGitHub {
> +    owner = "hotellogical05";

It seems like their username has changed:


```suggestion
    owner = "tanciaku";
```
