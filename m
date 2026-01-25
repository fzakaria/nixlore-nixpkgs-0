From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] models-dev: 0-unstable-2026-01-11 -> 0-unstable-2026-01-14
Date: Sun, 25 Jan 2026 20:24:16 +0000
Message-ID: <480029.c3797192186@nixpkgs.nixlore.dev>
In-Reply-To: <480029@nixpkgs.nixlore.dev>
References: <480029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480029#issuecomment-3797192186
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@seh Yes, that would be very helpful. I think it's also possible to reproduce the problem when cross-compiling on `aarch64` (with the `--system aarch64-darwin` flag). Clone nixpkgs, remove the `badPlatforms` attribute from the derivation and build `models-dev` locally with `nix build .#models-dev --print-build-logs`. I would be happy if someone figured out a fix. Ping me if you need any help.
