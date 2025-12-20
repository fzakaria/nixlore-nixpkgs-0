From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtree: init at 1.0.0-unstable-2022-05-19
Date: Sat, 20 Dec 2025 01:55:24 +0000
Message-ID: <472558.c3677209814@nixpkgs.nixlore.dev>
In-Reply-To: <472558@nixpkgs.nixlore.dev>
References: <472558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472558#issuecomment-3677209814
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it builds and runs, but is this meaningfully different from `freebsd.mtree`? the freebsd packaging has a compat layer such that `nix-build -A freebsd.mtree` actually is usable on Linux systems.
