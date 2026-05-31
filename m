From: "FriederHannenheim" <FriederHannenheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/fish: Cannot build fish_patched-completion-generator.drv
Date: Sun, 31 May 2026 11:02:28 +0000
Message-ID: <526265.c4586486189@nixpkgs.nixlore.dev>
In-Reply-To: <526265@nixpkgs.nixlore.dev>
References: <526265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526265#issuecomment-4586486189
X-GitHub-Login: FriederHannenheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually looks like my nix store got corrupted. `nix-store --verify --repair --check-contents` fixed it
