From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-init: read required data from boot.json
Date: Sun, 11 Jan 2026 17:45:47 +0000
Message-ID: <473273.rc2679968089@nixpkgs.nixlore.dev>
In-Reply-To: <473273.patch.b5bb5d22da42@nixpkgs.nixlore.dev>
References: <473273@nixpkgs.nixlore.dev> <473273.patch.b5bb5d22da42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473273#discussion_r2679968089
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-init/Cargo.toml b/pkgs/by-name/ni/nixos-init/Cargo.toml
> @@ -7,6 +7,9 @@ edition = "2024"
>  anyhow = "1.0.98"
>  log = "0.4.27"
>  env_logger = { version = "0.11.8", default-features = false }
> +serde = { version = "1.0.228", features = ["derive"] }
> +serde_json = "1.0.145"
> +bootspec = "2.0.0"

It makes me a little uneasy to depend on this in the core of Nixpkgs. Would probably be easy enough to do this without another dependency. What do you think?
