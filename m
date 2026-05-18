From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spell-cli: init at 0-unstable-2026-05-17
Date: Mon, 18 May 2026 17:44:22 +0000
Message-ID: <521276.r4312393012@nixpkgs.nixlore.dev>
In-Reply-To: <521276@nixpkgs.nixlore.dev>
References: <521276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521276#pullrequestreview-4312393012
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since you're pulling in Skia binaries, you'll need to set `sourceProvenance` to include `binaryCode`.

Alternatively, it should be possible to build skia from source (via. `SKIA_SOURCE_DIR`, `SKIA_GN_COMMAND`, etc.), see for example `pkgs/by-name/ne/neovide/package.nix`
