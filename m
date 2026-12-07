From: "spacedough" <spacedough@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclear: 0.6.48 -> 1.54.2
Date: Mon, 07 Dec 2026 22:53:56 +0000
Message-ID: <586518.c7498716173@nixpkgs.nixlore.dev>
In-Reply-To: <586518@nixpkgs.nixlore.dev>
References: <586518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586518#issuecomment-7498716173
X-GitHub-Login: spacedough
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped this branch to 1.58.0: https://github.com/Dev380/nixpkgs/pull/1

Only version + hash changed — the `player@<version>` tag scheme, the homepage move, and the GIO/GStreamer/libgpg-error fixes here are untouched. I verified the hash with `nix store prefetch-file` against `Nuclear_1.58.0_amd64.AppImage` and `nix-build -A nuclear` passes on x86_64-linux. Also added `sourceProvenance = [ binaryNativeCode ]`, since this wraps an upstream binary.

@Dev380 happy to have you squash it into your branch; otherwise it's ready as-is.

/cc @NotAShelf
