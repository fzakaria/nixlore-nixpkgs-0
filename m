From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: 1.23.1 -> 1.26.2
Date: Fri, 10 Apr 2026 12:28:33 +0000
Message-ID: <508533.rc3064226361@nixpkgs.nixlore.dev>
In-Reply-To: <508533.patch.9aa541565706@nixpkgs.nixlore.dev>
References: <508533@nixpkgs.nixlore.dev> <508533.patch.9aa541565706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508533#discussion_r3064226361
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
> @@ -166,6 +170,7 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.asl20;
>      maintainers = with lib.maintainers; [
>        booxter
> +      kaynetik

This was not part of the original patch that you backport.
