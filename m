From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [RFC] darwin.mkAppleDerivation: reduce closure size, meson: add mesonMinimal, python3: add withZlib flag
Date: Wed, 04 Nov 2026 01:38:39 +0000
Message-ID: <582736.c6620183441@nixpkgs.nixlore.dev>
In-Reply-To: <582736@nixpkgs.nixlore.dev>
References: <582736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582736#issuecomment-6620183441
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some tweaks, I opened https://github.com/NixOS/nixpkgs/pull/582947 to drop five packages from the Darwin bootstrap.

If you want to focus on reducing the closure size for Meson, it might be a good idea to update the PR title to reflect the narrowed scope. I’d also suggest dropping xcbuild and bootstrap_cmds from the PR. They’ll use the bootstrap versions of Meson and Ninja automatically from the bootstrap overlay, so changes to them shouldn’t be necessary.
