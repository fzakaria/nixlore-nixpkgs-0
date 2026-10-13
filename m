From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netbsd: Upgrade to 11, and switch to GCC NG
Date: Tue, 13 Oct 2026 19:26:03 +0000
Message-ID: <573715.rc4263058136@nixpkgs.nixlore.dev>
In-Reply-To: <573715.patch.3d5aa38b350a@nixpkgs.nixlore.dev>
References: <573715@nixpkgs.nixlore.dev> <573715.patch.3d5aa38b350a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573715#discussion_r4263058136
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/sys/base.nix b/pkgs/os-specific/bsd/netbsd/pkgs/sys/base.nix
> @@ -24,10 +24,6 @@
>    '';
>  
>    patches = [
> -    # Fix this error when building bootia32.efi and bootx64.efi:
> -    # error: PHDR segment not covered by LOAD segment
> -    ./no-dynamic-linker.patch
> -

Can we link in the commit message the CVS revision when this was fixed?
