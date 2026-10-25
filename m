From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgdamm: drop
Date: Sun, 25 Oct 2026 15:11:33 +0000
Message-ID: <578352.r5643809513@nixpkgs.nixlore.dev>
In-Reply-To: <578352@nixpkgs.nixlore.dev>
References: <578352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578352#pullrequestreview-5643809513
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that attempting to build `libgdamm` throws as expected
- Verified that `nix-env -qaP -f . --show-trace` still passes (tested without the alias)

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
