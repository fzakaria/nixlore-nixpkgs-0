From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinpog: init at 1.0
Date: Tue, 09 Jun 2026 15:36:18 +0000
Message-ID: <522991.rc3381924441@nixpkgs.nixlore.dev>
In-Reply-To: <522991.patch.c41c0e5ab339@nixpkgs.nixlore.dev>
References: <522991@nixpkgs.nixlore.dev> <522991.patch.c41c0e5ab339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522991#discussion_r3381924441
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinpog/package.nix b/pkgs/by-name/pi/pinpog/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  makeFlags = [ "pinpog" ];
> +
> +  nativeBuildInputs = [
> +    nasm
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [ qemu ];

This may not be necessary since we're using make wrapper. Unsure
