From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-settings: add missing runtime dependencies
Date: Wed, 23 Sep 2026 01:23:37 +0000
Message-ID: <566039.r5285712595@nixpkgs.nixlore.dev>
In-Reply-To: <566039@nixpkgs.nixlore.dev>
References: <566039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566039#pullrequestreview-5285712595
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also does ``cosmic-settings`` vendor ``cosmic-bg-config``? If so the existing nixpkgs ``cosmic-bg`` path fix does not apply right? The vendored crate would still contains the unpatched ``/usr/share/backgrounds/cosmic/...`` fallback paths, no idea if this is an actual issue but should probably check.
