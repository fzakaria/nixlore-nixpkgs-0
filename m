From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8852cu: init at `15788c8`
Date: Wed, 03 Sep 2025 17:43:03 +0000
Message-ID: <439899.rc2319727990@nixpkgs.nixlore.dev>
In-Reply-To: <439899.patch.0af2992063ea@nixpkgs.nixlore.dev>
References: <439899@nixpkgs.nixlore.dev> <439899.patch.0af2992063ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439899#discussion_r2319727990
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8852cu/default.nix b/pkgs/os-specific/linux/rtl8852cu/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    description = "Driver for Realtek rtl8852cu and rtl8832cu chipsets";
> +    homepage = "https://github.com/morrownr/rtl8852cu-20240510";
> +    license = lib.licenses.gpl2Only;
> +    platforms = [ "x86_64-linux" ];

Why?
