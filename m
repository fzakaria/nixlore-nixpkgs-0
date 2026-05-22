From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aspy-refactor-imports: drop
Date: Fri, 22 May 2026 16:59:42 +0000
Message-ID: <523031.r4347390702@nixpkgs.nixlore.dev>
In-Reply-To: <523031@nixpkgs.nixlore.dev>
References: <523031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523031#pullrequestreview-4347390702
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that attempting to build any of `python3{13,14}Packages.aspy-refactor-imports` throws as expected on `x86_64-linux`
- Verified that `nix-env -qaP -f . --show-trace` still passes on `x86_64-linux`

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
