From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipit: drop
Date: Sat, 16 May 2026 16:27:03 +0000
Message-ID: <520970.r4303927754@nixpkgs.nixlore.dev>
In-Reply-To: <520970@nixpkgs.nixlore.dev>
References: <520970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520970#pullrequestreview-4303927754
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that attempting to build `clipit` throws as expected on `x86_64-linux`
- Verified that `nix-env -qaP -f . --show-trace` still passes on `x86_64-linux`

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
