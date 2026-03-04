From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] home-assistant: 2026.2.3 -> 2026.3.1
Date: Wed, 04 Mar 2026 15:05:01 +0000
Message-ID: <496442.rc2884314961@nixpkgs.nixlore.dev>
In-Reply-To: <496442.rc2884237033@nixpkgs.nixlore.dev>
References: <496442@nixpkgs.nixlore.dev> <496442.rc2884237033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496442#discussion_r2884314961
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
> @@ -262,7 +263,7 @@ stdenv.mkDerivation rec {
>      "chip_config_memory_debug_dmalloc=false"
>      ''chip_mdns="minimal"''
>      ''chip_minmdns_default_policy="libnl"''
> -    ''chip_python_version="${lib.versions.majorMinor python.version}"''
> +    ''chip_python_version="${version}"''

Yes, otherwise the wheel metadata version is 3.13/3.14, not 2025.7.0.

See also https://github.com/home-assistant-libs/chip-wheels/blob/a6d5dc3d3814f16df0662d6dfaf477e9db22705b/0001-Support-custom-platform-tag.patch#L24
