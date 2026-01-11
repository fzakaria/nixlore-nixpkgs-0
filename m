From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: remove by-name overrides
Date: Sun, 11 Jan 2026 13:49:54 +0000
Message-ID: <474456.rc2679559824@nixpkgs.nixlore.dev>
In-Reply-To: <474456.patch.1d96fe4f4108@nixpkgs.nixlore.dev>
References: <474456@nixpkgs.nixlore.dev> <474456.patch.1d96fe4f4108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474456#discussion_r2679559824
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rabbitmq-server/package.nix b/pkgs/by-name/ra/rabbitmq-server/package.nix
> @@ -39,6 +40,8 @@ let
>        systemd # for systemd unit activation check
>      ]
>    );
> +
> +  beamPackages = beam27Packages.extend (self: super: { elixir = elixir_1_17; });

This was using `elixir_1_18`, I assume this older version got stuck after a rebase.
