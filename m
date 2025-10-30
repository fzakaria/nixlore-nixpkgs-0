From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] all-packages: do not export lib functions from pkgs
Date: Thu, 30 Oct 2025 16:18:54 +0000
Message-ID: <455775.r3400431909@nixpkgs.nixlore.dev>
In-Reply-To: <455775@nixpkgs.nixlore.dev>
References: <455775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455775#pullrequestreview-3400431909
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The changes in `pkgs/top-level/all-packages.nix` and in `pkgs/test/default.nix` could be minimized with `let` blocks. I think this would be better from a performance standpoint as well, since it would hoist those above uses above the `pkgs` fixpoint.

Not blocking. It would make the diff significantly shorter.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
