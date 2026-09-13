From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nix: Support local-only store
Date: Sun, 13 Sep 2026 17:25:00 +0000
Message-ID: <536721.c5654857221@nixpkgs.nixlore.dev>
In-Reply-To: <536721@nixpkgs.nixlore.dev>
References: <536721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536721#issuecomment-5654857221
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in the thread above, I think this PR broke my config in which I have a host following nixos-unstable and a guest container pinned to 26.05; attempting to rebuild fails at eval time looking for `nix.daemon`; I've worked around by just adding that as a dummy module option.

Would it be reasonable to backport this to avoid breakage for others in this situation?
