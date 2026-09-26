From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alac: drop
Date: Sat, 26 Sep 2026 17:45:29 +0000
Message-ID: <567178.r5326779869@nixpkgs.nixlore.dev>
In-Reply-To: <567178@nixpkgs.nixlore.dev>
References: <567178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567178#pullrequestreview-5326779869
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM (after fixing the typos)
- Verified that `nix-build -A alac` throws as expected
- Verified that `nix-env -qaP -f . --show-trace` still passes

Reviewed-by: thunze <thunze@users.noreply.github.com>
