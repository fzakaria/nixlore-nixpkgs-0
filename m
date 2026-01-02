From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redlib: Make into modular service
Date: Fri, 02 Jan 2026 18:28:59 +0000
Message-ID: <475372.rc2658208130@nixpkgs.nixlore.dev>
In-Reply-To: <475372.patch.b45307bdcf55@nixpkgs.nixlore.dev>
References: <475372@nixpkgs.nixlore.dev> <475372.patch.b45307bdcf55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475372#discussion_r2658208130
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/redlib.nix b/nixos/modules/services/misc/redlib.nix
> @@ -39,121 +28,47 @@ in
> [...]
> +          ]
> +      )
> +      [
> +        "package"
> +        "address"
> +        "port"
> +        "settings"
> +      ];

Tech debt / missing feature in module system: make this automatic when the path leads to an option tree instead of a single option.
(no action required here)
