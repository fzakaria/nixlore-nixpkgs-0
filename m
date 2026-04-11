From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/userborn: manage /etc/sub{u,g}id
Date: Sat, 11 Apr 2026 04:08:08 +0000
Message-ID: <508608.rc3067566276@nixpkgs.nixlore.dev>
In-Reply-To: <508608@nixpkgs.nixlore.dev>
References: <508608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508608#discussion_r3067566276
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-subids/Cargo.toml b/pkgs/by-name/ni/nixos-subids/Cargo.toml
> @@ -0,0 +1,16 @@
> [...]
> +anyhow = "1"
> +log = "0.4"
> +env_logger = { version = "0.11", default-features = false }
> +serde = { version = "1", features = ["derive"] }
> +serde_json = "1"
> +
> +[dev-dependencies]
> +tempfile = "3"

unused dependency
