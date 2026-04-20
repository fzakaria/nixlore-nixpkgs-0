From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim-unwrapped: fails to launch on aarch64-linux
Date: Mon, 20 Apr 2026 20:30:16 +0000
Message-ID: <511755.c4284078305@nixpkgs.nixlore.dev>
In-Reply-To: <511755@nixpkgs.nixlore.dev>
References: <511755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511755#issuecomment-4284078305
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last working version I can run is the one from my first screenshot above aka `nix run github:NixOS/nixpkgs/b035e3d#neovim -- --clean` (https://github.com/NixOS/nixpkgs/commit/b035e3d cherry-picked on fda6b0917a502c8198ef2de613dbad0efa411dca latter which in turn also does not run for me) - that was the one running fine up until including today with `-- --clean` but also without aka or as I would attribute it before the `v12

@PerchunPak `nix run github:NixOS/nixpkgs/f69a5d55d0627c117ba244a0b8216f59dec2a205#neovim -- --clean` again does not run.
