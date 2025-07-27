From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quasar: init at 0-unstable-2024-12-23
Date: Sun, 27 Jul 2025 06:48:59 +0000
Message-ID: <428784.rc2233783379@nixpkgs.nixlore.dev>
In-Reply-To: <428784.patch.50a6b54f416e@nixpkgs.nixlore.dev>
References: <428784@nixpkgs.nixlore.dev> <428784.patch.50a6b54f416e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428784#discussion_r2233783379
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quasar/package.nix b/pkgs/by-name/qu/quasar/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  python3,
> +  pkg-config,
> +  jack1,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "quasar";
> +  version = "1.0.6";

Where does the version come from? The only place i found it in is a `default.nix`, which can't be used as versioning source, nor the repo has any tags
