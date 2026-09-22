From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhine: init at 0.4.1, river-channel: init at 0.4.1
Date: Tue, 22 Sep 2026 20:48:10 +0000
Message-ID: <563730.rc4076341122@nixpkgs.nixlore.dev>
In-Reply-To: <563730.patch.feaaaaedcf3f@nixpkgs.nixlore.dev>
References: <563730@nixpkgs.nixlore.dev> <563730.patch.feaaaaedcf3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563730#discussion_r4076341122
X-GitHub-Login: Atemu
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

Is this really a derivative work of w-p? I'd assume it only gets used for code-generation of the interfaces used?

If this really is a derivative work of w-p, it'd be great if you could use a proper composite license.
