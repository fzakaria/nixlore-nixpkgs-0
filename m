From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tbats: drop
Date: Mon, 11 May 2026 19:40:54 +0000
Message-ID: <518444.r4266851937@nixpkgs.nixlore.dev>
In-Reply-To: <518444@nixpkgs.nixlore.dev>
References: <518444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518444#pullrequestreview-4266851937
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that trying to build any of `python3{13,14}Packages.tbats` throws as expected on `x86_64-linux`
- Verified that `nix-env -qaP -f . --show-trace` still passes on `x86_64-linux`

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
