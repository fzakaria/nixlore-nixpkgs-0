From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Sun, 18 Jan 2026 11:11:49 +0000
Message-ID: <481112.rc2702327252@nixpkgs.nixlore.dev>
In-Reply-To: <481112.rc2702033867@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev> <481112.rc2702033867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#discussion_r2702327252
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grub2/package.nix b/pkgs/by-name/gr/grub2/package.nix
> @@ -103,485 +91,38 @@ assert lib.asserts.assertMsg (
> [...]
> +  src = fetchurl {
> +    url = "mirror://gnu/grub/grub-${version}.tar.xz";
> +    hash = "sha256-vI08c1NbiDjYyOJlTXPtxOaujIrNtF1d9dyaFUdEbUM=";
>    };
> 
>    patches = [
>      ./fix-bash-completion.patch
> -    ./add-hidden-menu-entries.patch

Sorry. I wasn't aware you didn't want anything to do with GRUB. 

I just pressed the shiny blue "Request review" button on all of the suggestions. I'll be a bit more careful next time.
