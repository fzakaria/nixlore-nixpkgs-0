From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tago: drop
Date: Thu, 13 Aug 2026 21:51:15 +0000
Message-ID: <550007.r4931922520@nixpkgs.nixlore.dev>
In-Reply-To: <550007@nixpkgs.nixlore.dev>
References: <550007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550007#pullrequestreview-4931922520
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that `nix-build -A python3Packages.tago` throws as expected
- Verified that `nix-env -qaP -f . --show-trace` still passes

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
