From: "poyo86" <poyo86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtualgamepad-pc: init at 0.4.1
Date: Tue, 13 Jan 2026 10:17:44 +0000
Message-ID: <473749.rc2685749055@nixpkgs.nixlore.dev>
In-Reply-To: <473749.rc2684941025@nixpkgs.nixlore.dev>
References: <473749@nixpkgs.nixlore.dev> <473749.rc2684941025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473749#discussion_r2685749055
X-GitHub-Login: poyo86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/virtualgamepad-pc/package.nix b/pkgs/by-name/vi/virtualgamepad-pc/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    cmake
> +    qt6.wrapQtAppsHook
> +    pkg-config
> +    qrcodegencpp
> +  ];
> +
> +  cmakeFlags = [
> +    "-DPORTABLE_BUILD=OFF"

> Why would we need this?

Because of this: https://github.com/kitswas/VirtualGamePad-PC/issues/22, which is also the reason the second patch is included. I will include a comment for it
