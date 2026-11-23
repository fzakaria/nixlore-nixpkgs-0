From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libsepol, libselinux: enable strictDeps, structuredAttrs, fix pkgConfigModules, add testMetaPkgConfig
Date: Mon, 23 Nov 2026 11:42:06 +0000
Message-ID: <591376.c7099975613@nixpkgs.nixlore.dev>
In-Reply-To: <591376@nixpkgs.nixlore.dev>
References: <591376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591376#issuecomment-7099975613
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ah thank you for doing this one - it was on my list - I'm currently trying to get `pkgsStrict.pkgsStructured.guix` fully cached!

I'm trying to do the same for `qt6.qtbase` fwiw. Most changes required for that have a PR (but there is a Haskell-shaped hole in the coverage). I'll add you as a reviewer for the ones that overlap with `guix`.
