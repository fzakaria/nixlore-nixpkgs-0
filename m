From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aic8800: init at 4.0+git20250410.b99ca8b6-2
Date: Wed, 07 Jan 2026 12:37:01 +0000
Message-ID: <443520.rc2668268289@nixpkgs.nixlore.dev>
In-Reply-To: <443520.patch.6e16b6370e7f@nixpkgs.nixlore.dev>
References: <443520@nixpkgs.nixlore.dev> <443520.patch.6e16b6370e7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443520#discussion_r2668268289
X-GitHub-Login: alyssais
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

I think this is the wrong link, because that issue is about the license of the driver, not the firmware.
