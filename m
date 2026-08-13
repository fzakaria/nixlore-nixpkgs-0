From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waon: drop
Date: Thu, 13 Aug 2026 17:56:30 +0000
Message-ID: <552363.r4930078478@nixpkgs.nixlore.dev>
In-Reply-To: <552363@nixpkgs.nixlore.dev>
References: <552363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552363#pullrequestreview-4930078478
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that `nix-build -A waon` throws as expected
- Verified that `nix-env -qaP -f . --show-trace` still passes

Reviewed-by: thunze <thunze@users.noreply.github.com>
