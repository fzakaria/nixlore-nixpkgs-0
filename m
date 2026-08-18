From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotify: modernize and refactor
Date: Tue, 18 Aug 2026 19:35:08 +0000
Message-ID: <553987.rc3807311680@nixpkgs.nixlore.dev>
In-Reply-To: <553987.rc3807208997@nixpkgs.nixlore.dev>
References: <553987@nixpkgs.nixlore.dev> <553987.rc3807208997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553987#discussion_r3807311680
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotify/linux.nix b/pkgs/by-name/sp/spotify/linux.nix
> @@ -65,54 +56,57 @@
> [...]
> +    dbus
> +    at-spi2-core
> +    cups
> +    libGL
> +    udev
> +    systemdLibs
>      libxcb
> +    #libx11

As I wrote in the comment:
Copied CEF Dependencies with duplicates commented out

So essentially the spotify binary itself requires these dependencies already so they are duplicates.
I didnt remove them so that the list is still the same as in the cef-binary package, so one can quickly sync it in the future
