From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.vendor-reset: unstable-2024-04-16 -> unstable-2026-06-29
Date: Sat, 21 Nov 2026 16:14:28 +0000
Message-ID: <588646.rc4653587692@nixpkgs.nixlore.dev>
In-Reply-To: <588646.patch.e236dce2036a@nixpkgs.nixlore.dev>
References: <588646@nixpkgs.nixlore.dev> <588646.patch.e236dce2036a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588646#discussion_r4653587692
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/vendor-reset/default.nix b/pkgs/os-specific/linux/vendor-reset/default.nix
> @@ -8,23 +8,15 @@
> [...]
>    };
>  
> -  patches = [
> -    # This is a temporary, vendored version of this upstream PR:
> -    # https://github.com/gnif/vendor-reset/pull/86
> -    # As soon as it is merged, we should be able to update this
> -    # module and remove the patch.
> -    ./fix-linux-6.12-build.patch

if this patch is now unused, please remove it from the tree
