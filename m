From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] processing: Move to gradle-based build
Date: Sun, 30 Nov 2025 22:25:25 +0000
Message-ID: <466611.c3593659982@nixpkgs.nixlore.dev>
In-Reply-To: <466611@nixpkgs.nixlore.dev>
References: <466611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466611#issuecomment-3593659982
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream generates a binary called `Processing` instead of `processing` now, which breaks `nix run nixpkgs#processing` (since that case-sensitively looks for `bin/processing`). How does one typically resolve this? Is there an attribute I can override, or should we just rename the binary back to `processing` (overriding upstream)?

set meta.mainProgram to `Processing`
