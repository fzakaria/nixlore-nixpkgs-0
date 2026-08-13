From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tahoma-api: drop
Date: Thu, 13 Aug 2026 22:02:37 +0000
Message-ID: <550009.r4932009686@nixpkgs.nixlore.dev>
In-Reply-To: <550009@nixpkgs.nixlore.dev>
References: <550009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550009#pullrequestreview-4932009686
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yeah, pretty sure the module is not even usable anymore. Home assistant also removed their integration with it at some point: https://github.com/home-assistant/core/pull/62607, https://github.com/home-assistant/core/pull/49403.

- Diff LGTM
- Verified that `nix-build -A python3Packages.tahoma-api` throws as expected
- Verified that `nix-env -qaP -f . --show-trace` still passes

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
