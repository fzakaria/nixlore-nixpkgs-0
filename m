From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] guile: Clean up derivations, make a generic guile builder
Date: Sat, 08 Nov 2025 11:54:19 +0000
Message-ID: <447898.r3436981812@nixpkgs.nixlore.dev>
In-Reply-To: <447898@nixpkgs.nixlore.dev>
References: <447898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447898#pullrequestreview-3436981812
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built some more packages, tried cross-compiling as well. Cross-compiling some `guile-*`packages doesn't work (e.g. `guile-websocket`), but those don't seem to be regressions.

Also tried this PR on macOS, just one comment for that.
