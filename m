From: "spacedough" <spacedough@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclear: 0.6.48 -> 1.54.2
Date: Mon, 07 Dec 2026 23:03:54 +0000
Message-ID: <586518.c7498934447@nixpkgs.nixlore.dev>
In-Reply-To: <586518@nixpkgs.nixlore.dev>
References: <586518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586518#issuecomment-7498934447
X-GitHub-Login: spacedough
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Superseded by #598993, which carries this branch's packaging forward with a 1.58.0 bump. Hash verified with `nix store prefetch-file` against `Nuclear_1.58.0_amd64.AppImage`, and `nix-build -A nuclear` passes on x86_64-linux. @Dev380 is credited as co-author on the commit.

I opened it because this PR has had no author activity for four weeks and the package is still at 0.6.48. If you come back to this branch, I'm happy to close mine and let yours land — the packaging work here is the valuable part, the version bump is three lines.
