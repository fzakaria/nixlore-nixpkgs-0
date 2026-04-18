From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymystem3: drop
Date: Sat, 18 Apr 2026 23:22:35 +0000
Message-ID: <511029.r4135261540@nixpkgs.nixlore.dev>
In-Reply-To: <511029@nixpkgs.nixlore.dev>
References: <511029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511029#pullrequestreview-4135261540
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that `nix-build -A python3{13,14}Packages.pymystem3` fail as expected
- Verified that `nix-env -qaP -f . --show-trace` still passes
- Verified that there are no other references to the package in the tree

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
