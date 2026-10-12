From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhine: init at 0.4.1, river-channel: init at 0.4.1
Date: Mon, 12 Oct 2026 20:35:34 +0000
Message-ID: <563730.rc4252103252@nixpkgs.nixlore.dev>
In-Reply-To: <563730.rc4076341122@nixpkgs.nixlore.dev>
References: <563730@nixpkgs.nixlore.dev> <563730.rc4076341122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563730#discussion_r4252103252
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

In river's case, it distributes its own wayland protocol definition files for its river protocols under the MIT license.
