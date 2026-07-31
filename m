From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hqplayer-desktop: drop
Date: Fri, 31 Jul 2026 12:47:47 +0000
Message-ID: <520980.r4828586601@nixpkgs.nixlore.dev>
In-Reply-To: <520980@nixpkgs.nixlore.dev>
References: <520980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520980#pullrequestreview-4828586601
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that `NIXPKGS_ALLOW_UNFREE=1 nix-build -A hqplayer-desktop` throws as expected
- Verified that `nix-env -qaP -f . --show-trace` still passes

Reviewed-by: thunze <thunze@users.noreply.github.com>
