From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.toml: modernize and migrate to pyproject
Date: Fri, 22 May 2026 13:55:23 +0000
Message-ID: <523009.c4519327104@nixpkgs.nixlore.dev>
In-Reply-To: <523009@nixpkgs.nixlore.dev>
References: <523009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523009#issuecomment-4519327104
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

44479 rebuilds that could've been avoided with content-addressed derivations, because before and after this PR `nix store make-content-addressed` gives the same result.
