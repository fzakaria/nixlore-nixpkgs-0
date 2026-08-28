From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflare-dynamic-dns: modernize
Date: Fri, 28 Aug 2026 17:57:42 +0000
Message-ID: <555864.rc3882845635@nixpkgs.nixlore.dev>
In-Reply-To: <555864.rc3882797009@nixpkgs.nixlore.dev>
References: <555864@nixpkgs.nixlore.dev> <555864.rc3882797009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555864#discussion_r3882845635
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudflare-dynamic-dns/package.nix b/pkgs/by-name/cl/cloudflare-dynamic-dns/package.nix
> @@ -22,15 +23,15 @@ buildGoModule (finalAttrs: {
>  
>    ldflags = [
>      "-s"
> -    "-w"

-s implies -w in recent go versions
