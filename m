From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpdris2-rs: init at 1.0.2
Date: Tue, 15 Jul 2025 09:25:22 +0000
Message-ID: <425185.rc2206965187@nixpkgs.nixlore.dev>
In-Reply-To: <425185.patch.9ab4929950d0@nixpkgs.nixlore.dev>
References: <425185@nixpkgs.nixlore.dev> <425185.patch.9ab4929950d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425185#discussion_r2206965187
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpdris2-rs/package.nix b/pkgs/by-name/mp/mpdris2-rs/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    longDescription = ''
> +      A lightweight implementation of MPD to D-Bus bridge, which exposes MPD
> +      player and playlist information onto MPRIS2 interface so other programs
> +      can use this generic interface to retrieve MPD's playback state.
> +    '';
> +    homepage = "https://github.com/szclsya/mpdris2-rs";
> +    changelog = "https://github.com/szclsya/mpdris2-rs/releases/tag/${finalAttrs.src.rev}";
> +    license = lib.licenses.gpl3Only;

ah damn, forgot to change it to gpl3Plus (as specified in Cargo.toml)
