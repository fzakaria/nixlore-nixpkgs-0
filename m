From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: cleanup after bump of minver
Date: Tue, 12 Aug 2025 14:22:37 +0000
Message-ID: <433101.r3110925391@nixpkgs.nixlore.dev>
In-Reply-To: <433101@nixpkgs.nixlore.dev>
References: <433101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433101#pullrequestreview-3110925391
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like nothing here will break the minver check code path (which I think is important to keep working on 2.3 for now).

BTW, maybe we should add a check to other entry points like `nixos/{default,eval-config}.nix` and the flake.
