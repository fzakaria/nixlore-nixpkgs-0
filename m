From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhine: init at 0.4.1, river-channel: init at 0.4.1
Date: Mon, 12 Oct 2026 23:10:27 +0000
Message-ID: <563730.rc4253131345@nixpkgs.nixlore.dev>
In-Reply-To: <563730.rc4076341122@nixpkgs.nixlore.dev>
References: <563730@nixpkgs.nixlore.dev> <563730.rc4076341122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563730#discussion_r4253131345
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rh/rhine/package.nix b/pkgs/by-name/rh/rhine/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    maintainers = with lib.maintainers; [ OulipianSummer ];
> +    license = with lib.licenses; [
> +      # rhine
> +      gpl3Only
> +
> +      # wayland protocols
> +      mit
> +    ];

OK, sounds like we're safe to just move forward with a single license then since I can't imagine rhine would be duplicating that work. Always open to @Sivecano correcting me, however.
