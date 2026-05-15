From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libva1,libva1-minimal: drop
Date: Fri, 15 May 2026 14:35:38 +0000
Message-ID: <519971.r4298944229@nixpkgs.nixlore.dev>
In-Reply-To: <519971@nixpkgs.nixlore.dev>
References: <519971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519971#pullrequestreview-4298944229
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that trying to build any of `libva1{,-minimal}` throws as expected on `x86_64-linux`
- Verified that `nix-env -qaP -f . --show-trace` still passes on `x86_64-linux`

Yup, let's merge once the restriction has been lifted (5/24 according to the release schedule).

Reviewed-by: thunze <thunze@users.noreply.github.com>
