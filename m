From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zebrafy: drop
Date: Mon, 11 May 2026 19:36:54 +0000
Message-ID: <518435.r4266820008@nixpkgs.nixlore.dev>
In-Reply-To: <518435@nixpkgs.nixlore.dev>
References: <518435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518435#pullrequestreview-4266820008
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that trying to build any of `python3{13,14}Packages.zebrafy` throws as expected on `x86_64-linux`
- Verified that `nix-env -qaP -f . --show-trace` still passes on `x86_64-linux`

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
