From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidiaPackages.new_feature: 590.48.01 -> 610.43.02
Date: Sun, 31 May 2026 08:28:25 +0000
Message-ID: <524509.rc3329925703@nixpkgs.nixlore.dev>
In-Reply-To: <524509.rc3329918469@nixpkgs.nixlore.dev>
References: <524509@nixpkgs.nixlore.dev> <524509.rc3329918469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524509#discussion_r3329925703
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
> @@ -142,7 +142,7 @@ installPhase() {
>  
>      if [ -n "$firmware" ]; then
>          # Install the GSP firmware
> -        install -Dm644 -t $firmware/lib/firmware/nvidia/$version firmware/gsp*.bin
> +        install -Dm644 -t $firmware/lib/firmware/nvidia/$version firmware/*.bin

done
