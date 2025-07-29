From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alfaview: add xcb-util-cursor dependency
Date: Tue, 29 Jul 2025 13:42:57 +0000
Message-ID: <429348.rc2239880318@nixpkgs.nixlore.dev>
In-Reply-To: <429348.rc2239864553@nixpkgs.nixlore.dev>
References: <429348@nixpkgs.nixlore.dev> <429348.rc2239864553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429348#discussion_r2239880318
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alfaview/package.nix b/pkgs/by-name/al/alfaview/package.nix
> @@ -21,6 +21,7 @@
>    libgbm,
>    openssl,
>    systemd,
> +  xcb-util-cursor,

Looks like it. https://nixos.org/manual/nixpkgs/stable/#var-stdenv-buildInputs
