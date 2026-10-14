From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentyrian2000: init at 2000.20250408
Date: Wed, 14 Oct 2026 16:03:07 +0000
Message-ID: <567565.rc4273206149@nixpkgs.nixlore.dev>
In-Reply-To: <567565.rc4249762277@nixpkgs.nixlore.dev>
References: <567565@nixpkgs.nixlore.dev> <567565.rc4249762277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567565#discussion_r4273206149
X-GitHub-Login: iedame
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

Done, thank you!
