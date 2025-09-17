From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aic8800: init at 4.0+git20250410.b99ca8b6-2
Date: Wed, 17 Sep 2025 17:44:51 +0000
Message-ID: <443520.rc2356271577@nixpkgs.nixlore.dev>
In-Reply-To: <443520.rc2353349298@nixpkgs.nixlore.dev>
References: <443520@nixpkgs.nixlore.dev> <443520.rc2353349298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443520#discussion_r2356271577
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/aic8800/default.nix b/pkgs/os-specific/linux/aic8800/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/radxa-pkg/aic8800";
> +    description = "Aicsemi aic8800 Wi-Fi driver";
> +    license = with lib.licenses; [
> +      gpl3Only

Radxa has confirmed that it licensed under GPLv2: https://github.com/radxa-pkg/aic8800/issues/54

Could we continue to review.
