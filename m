From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] aic8800: init at 1.0.7
Date: Fri, 05 Sep 2025 04:31:25 +0000
Message-ID: <437452.rc2324065534@nixpkgs.nixlore.dev>
In-Reply-To: <437452.rc2303353119@nixpkgs.nixlore.dev>
References: <437452@nixpkgs.nixlore.dev> <437452.rc2303353119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437452#discussion_r2324065534
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aic8800/package.nix b/pkgs/by-name/ai/aic8800/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Kernel modules for BrosTrend AX300 WiFi 6";
> +    platforms = lib.platforms.linux;
> +    homepage = "https://linux.brostrend.com/troubleshooting/source-code/";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ darkprof83 ];
> +    broken = kernel.kernelOlder "5.4" || kernel.kernelAtLeast "6.13";

add more patches from https://github.com/radxa-pkg/aic8800/tree/main/debian/patches
