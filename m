From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] discord: bump
Date: Sat, 31 Oct 2026 19:23:03 +0000
Message-ID: <581475.c6548039275@nixpkgs.nixlore.dev>
In-Reply-To: <581475@nixpkgs.nixlore.dev>
References: <581475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581475#issuecomment-6548039275
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context, Linux is failing because the workaround for OpenH264 in [`linux.nix`](https://github.com/NixOS/nixpkgs/blob/f2c4d0dfe2ce21b353654096282e7ec6418c3f30/pkgs/by-name/di/discord/linux.nix#L228-L231) expects `libopenh264-2.5.1-linux64.7.so` in `core.asar`, but that string is missing from the updated stable module
