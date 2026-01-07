From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aic8800: init at 4.0+git20250410.b99ca8b6-2
Date: Wed, 07 Jan 2026 16:26:13 +0000
Message-ID: <443520.rc2669135515@nixpkgs.nixlore.dev>
In-Reply-To: <443520.rc2668268289@nixpkgs.nixlore.dev>
References: <443520@nixpkgs.nixlore.dev> <443520.rc2668268289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443520#discussion_r2669135515
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aic8800-firmware/package.nix b/pkgs/by-name/ai/aic8800-firmware/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/deepin-community/aic8800";
> +    description = "Aicsemi aic8800 Wi-Fi driver firmware";
> +    # https://github.com/radxa-pkg/aic8800/issues/54

https://github.com/Cryolitia-Forks/nixpkgs/blob/6e16b6370e7f7bd26d80fab5e5e4237b3455bb59/pkgs/by-name/ai/aic8800-firmware/package.nix#L32-L33

How about it now?
