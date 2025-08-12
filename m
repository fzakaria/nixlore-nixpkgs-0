From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] linux_hardened: only provide latest LTS and latest stable version
Date: Tue, 12 Aug 2025 16:01:59 +0000
Message-ID: <432561.rc2270428202@nixpkgs.nixlore.dev>
In-Reply-To: <432561.patch.eb28e9287c61@nixpkgs.nixlore.dev>
References: <432561@nixpkgs.nixlore.dev> <432561.patch.eb28e9287c61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432561#discussion_r2270428202
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-rt-5.10.nix b/pkgs/os-specific/linux/kernel/linux-rt-5.10.nix
> @@ -40,6 +40,7 @@ buildLinux (
>        in
>        [ rt-patch ] ++ kernelPatches;
>  
> +    isLTS = true;

nit: whitespace (feel free to ignore)
