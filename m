From: "claymorwan" <claymorwan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shiru: init at 6.6.0
Date: Wed, 24 Dec 2025 15:25:34 +0000
Message-ID: <467929.c3690094309@nixpkgs.nixlore.dev>
In-Reply-To: <467929@nixpkgs.nixlore.dev>
References: <467929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467929#issuecomment-3690094309
X-GitHub-Login: claymorwan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oops i think I pressed the wrong thing, but yea I just wanted to point out two little things
- first is that the desktop entry isn't installed, u should add `copyDesktopItems` to ur `nativeBuildInputs` and it'll install it
- secondly, it seems like `pnpm.configHook` and `pnpm.fetchDeps` are deprecated, i think u should replace them with `pnpmConfigHook` and `fetchPnpmDeps`
