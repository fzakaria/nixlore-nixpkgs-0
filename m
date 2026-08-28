From: "Zebradil" <Zebradil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflare-dynamic-dns: modernize
Date: Fri, 28 Aug 2026 17:51:34 +0000
Message-ID: <555864.rc3882797009@nixpkgs.nixlore.dev>
In-Reply-To: <555864.patch.faa140fd8252@nixpkgs.nixlore.dev>
References: <555864@nixpkgs.nixlore.dev> <555864.patch.faa140fd8252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555864#discussion_r3882797009
X-GitHub-Login: Zebradil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudflare-dynamic-dns/package.nix b/pkgs/by-name/cl/cloudflare-dynamic-dns/package.nix
> @@ -22,15 +23,15 @@ buildGoModule (finalAttrs: {
>  
>    ldflags = [
>      "-s"
> -    "-w"

What's the motivation to remove this flag?
