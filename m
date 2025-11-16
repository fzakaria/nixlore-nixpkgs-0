From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [25.05] podman-desktop: 1.19.1 -> 1.22.1; bump to electron_38
Date: Sun, 16 Nov 2025 22:00:10 +0000
Message-ID: <462053.rc2532269824@nixpkgs.nixlore.dev>
In-Reply-To: <462053.rc2531481986@nixpkgs.nixlore.dev>
References: <462053@nixpkgs.nixlore.dev> <462053.rc2531481986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462053#discussion_r2532269824
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
> @@ -71,11 +73,8 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
>  
> -  # Don't attempt to sign the darwin app bundle.
> -  # It's impure and may fail in some restricted environments.
> -  CSC_IDENTITY_AUTO_DISCOVERY = lib.optionals stdenv.hostPlatform.isDarwin "false";
> -
>    nativeBuildInputs = [
> +    makeWrapper

I should have probably made it clear that it's a backport series, so no new developments will happen in the branch. I added `[25.05]` tag to the title to be clear about it.
