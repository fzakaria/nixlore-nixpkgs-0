From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentyrian2000: init at 2000.20250408
Date: Mon, 12 Oct 2026 15:33:00 +0000
Message-ID: <567565.rc4249762277@nixpkgs.nixlore.dev>
In-Reply-To: <567565.patch.c37641af815a@nixpkgs.nixlore.dev>
References: <567565@nixpkgs.nixlore.dev> <567565.patch.c37641af815a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567565#discussion_r4249762277
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentyrian2000/package.nix b/pkgs/by-name/op/opentyrian2000/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    description = ''Open source port of the game "Tyrian 2000"'';
> +    homepage = "https://github.com/KScl/opentyrian2000";
> +    mainProgram = "opentyrian2000";
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    license = with lib.licenses; [
> +      gpl2Plus
> +      unfree
> +    ]; # freeware data assets

Is there any way to indicate which parts are which?
