From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openhd: init at 2.6.0-unstable
Date: Wed, 08 Oct 2025 04:58:55 +0000
Message-ID: <449643.rc2412503103@nixpkgs.nixlore.dev>
In-Reply-To: <449643.patch.075ebee9f2a7@nixpkgs.nixlore.dev>
References: <449643@nixpkgs.nixlore.dev> <449643.patch.075ebee9f2a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449643#discussion_r2412503103
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openhd/package.nix b/pkgs/by-name/op/openhd/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +, libpcap
> +, libsodium
> +, lib
> +, nlohmann_json
> +, spdlog
> +, poco
> +, withSDL2 ? false
> +, SDL2

ah yes, you must use Nixfmt v1
