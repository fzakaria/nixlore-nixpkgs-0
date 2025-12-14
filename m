From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ivpn*: 3.14.34 -> 3.15.0
Date: Sun, 14 Dec 2025 21:45:39 +0000
Message-ID: <467943.rc2617516701@nixpkgs.nixlore.dev>
In-Reply-To: <467943.patch.c958628e418f@nixpkgs.nixlore.dev>
References: <467943@nixpkgs.nixlore.dev> <467943.patch.c958628e418f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467943#discussion_r2617516701
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/iv/ivpn/package.nix b/pkgs/by-name/iv/ivpn/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  wirelesstools,
> +  nix-update-script,
> +}:
> +
> +let
> +  version = "3.15.0";
> +in
> +buildGoModule rec {

```suggestion
buildGoModule (finalAttrs: {
```
