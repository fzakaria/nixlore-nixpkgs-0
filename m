From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitfs: drop
Date: Fri, 22 May 2026 10:17:32 +0000
Message-ID: <522910.r4344613923@nixpkgs.nixlore.dev>
In-Reply-To: <522910@nixpkgs.nixlore.dev>
References: <522910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522910#pullrequestreview-4344613923
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Package was marked as broken ~11 months ago
- Verified that `nix-build -A gitfs` throws as expected
- Verified that `nix-env -qaP -f . --show-trace` still passes

Reviewed-by: thunze <thunze@users.noreply.github.com>
