From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbmonster: drop
Date: Mon, 28 Sep 2026 17:07:35 +0000
Message-ID: <567836.r5342115890@nixpkgs.nixlore.dev>
In-Reply-To: <567836@nixpkgs.nixlore.dev>
References: <567836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567836#pullrequestreview-5342115890
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Fine by me if fabaff is fine with dropping.

- Diff LGTM
- Verified that `dbmonster` throws as expected on `x86_64-linux`
- Verified that `nix-env -qaP -f . --show-trace` still passes

Reviewed-by: thunze <thunze@users.noreply.github.com>
