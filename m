From: "RadxaYuntian" <RadxaYuntian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aic8800: init at 4.0+git20250410.b99ca8b6-2
Date: Sun, 28 Sep 2025 07:38:04 +0000
Message-ID: <443520.rc2384851089@nixpkgs.nixlore.dev>
In-Reply-To: <443520.rc2362783192@nixpkgs.nixlore.dev>
References: <443520@nixpkgs.nixlore.dev> <443520.rc2362783192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443520#discussion_r2384851089
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aic8800-firmware/package.nix b/pkgs/by-name/ai/aic8800-firmware/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/radxa-pkg/aic8800";
> +    description = "Aicsemi aic8800 Wi-Fi driver firmware";
> +    # https://github.com/radxa-pkg/aic8800/issues/54
> +    license = with lib.licenses; [
> +      gpl2Only

Probably gonna get on this after holiday. Too busy before 10/1.
