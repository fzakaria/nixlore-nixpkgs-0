From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ibind: init at 0.1.22
Date: Fri, 17 Apr 2026 21:20:44 +0000
Message-ID: <511008.c4271371276@nixpkgs.nixlore.dev>
In-Reply-To: <511008@nixpkgs.nixlore.dev>
References: <511008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511008#issuecomment-4271371276
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage seems like strictDeps is enabled by default (at least in `buildPython*`, no?

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/mk-python-derivation.nix#L147
