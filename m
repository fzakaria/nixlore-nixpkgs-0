From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking vendored Brotli decoders
Date: Tue, 03 Nov 2026 11:13:44 +0000
Message-ID: <578375.c6602330027@nixpkgs.nixlore.dev>
In-Reply-To: <578375@nixpkgs.nixlore.dev>
References: <578375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578375#issuecomment-6602330027
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looked at `waypaper-engine` and `aonsoku`, both of the 7za seemed to have been unused build time deps.

For `waypaper-engine`, it seemed to leave the closure in https://github.com/NixOS/nixpkgs/commit/8931182214d7e92ce8605b9590d6b92de6e713b8 (I assume upstream project bumped dep locks)
For `aonsoku`, its still there, but unused. Made a PR to prune it from the final closure https://github.com/NixOS/nixpkgs/pull/582637
