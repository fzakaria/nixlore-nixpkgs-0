From: "soup6020" <soup6020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retroarch-bare: Fix deadlock in flush_wayland_fd()
Date: Mon, 01 Sep 2025 21:12:16 +0000
Message-ID: <438064.rc2314573660@nixpkgs.nixlore.dev>
In-Reply-To: <438064.rc2312438856@nixpkgs.nixlore.dev>
References: <438064@nixpkgs.nixlore.dev> <438064.rc2312438856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438064#discussion_r2314573660
X-GitHub-Login: soup6020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/retroarch-bare/package.nix b/pkgs/by-name/re/retroarch-bare/package.nix
> @@ -67,6 +68,13 @@ stdenv.mkDerivation rec {
>      rev = "v${version}";
>    };
>  
> +  extraPatches = [

It seems to me like it applies, the problems I was facing with the program disappear when building it with this included
