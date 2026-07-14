From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glycin in flatpak apps fails to launch, all SVG rendering broken, "Loader process exited early with status '1'Command"
Date: Tue, 14 Jul 2026 19:22:07 +0000
Message-ID: <535787.c4973076883@nixpkgs.nixlore.dev>
In-Reply-To: <535787@nixpkgs.nixlore.dev>
References: <535787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535787#issuecomment-4973076883
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colin-small Another way is to do like this config has done it: https://github.com/emma-the-rock/nix-dotfiles/commit/ed36775cf0ed9c3aa81a8b35541f51db9b0fcb13 (I found it linked through the upstream issue), then you only pull flatpak of the older version from an older nixpkgs but the rest of the system moves on.
