From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poptracker: 0.35.4 -> 0.36.0
Date: Thu, 19 Nov 2026 16:55:11 +0000
Message-ID: <590491.rc4632129353@nixpkgs.nixlore.dev>
In-Reply-To: <590491.patch.08fd7065825e@nixpkgs.nixlore.dev>
References: <590491@nixpkgs.nixlore.dev> <590491.patch.08fd7065825e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590491#discussion_r4632129353
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poptracker/package.nix b/pkgs/by-name/po/poptracker/package.nix
> @@ -15,35 +15,39 @@
> [...]
>  
> -  enableParallelBuilding = true;
> -
>    nativeBuildInputs = [
> -    util-linux
> -    makeWrapper
>      copyDesktopItems
> +    makeWrapper

Can we use `makeBinaryWrapper` instead?
