From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.legacy_535: drop
Date: Tue, 10 Feb 2026 12:05:35 +0000
Message-ID: <489047.rc2787572124@nixpkgs.nixlore.dev>
In-Reply-To: <489047.patch.62ee4aa343af@nixpkgs.nixlore.dev>
References: <489047@nixpkgs.nixlore.dev> <489047.patch.62ee4aa343af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489047#discussion_r2787572124
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -312,6 +312,8 @@ in
>          linux_rt_5_4 = throw "linux_rt 5.4 has been removed because it will reach its end of life within 25.11";
>  
>          linux_ham = throw "linux_ham has been removed in favour of the standard kernel packages";
> +
> +        nvidia_x11_legacy535 = throw "nvidiaPackages.legacy_535 has ended its life, see https://endoflife.date/nvidia";

I think `has reached end of life` is the more correct term 😅
