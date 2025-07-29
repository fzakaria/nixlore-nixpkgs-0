From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] journald-notify-nu: init at 0.1.0
Date: Tue, 29 Jul 2025 15:00:12 +0000
Message-ID: <429102.r3067985423@nixpkgs.nixlore.dev>
In-Reply-To: <429102@nixpkgs.nixlore.dev>
References: <429102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429102#pullrequestreview-3067985423
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wvhulle Instead of using claude for a nix package, I recommend using [`nix-init`](https://github.com/nix-community/nix-init) to generate a package definition. It uses good practices and generally gets you very close if your project isn't very complicated. Since this is your first contribution, I'd also recommend that you limit scope to just the package at first, the NixOS module can come later.
