From: "toyboot4e" <toyboot4e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] online-judge-verify-helper: remove from python3Packages
Date: Sat, 30 May 2026 08:48:39 +0000
Message-ID: <525880.r4395063751@nixpkgs.nixlore.dev>
In-Reply-To: <525880@nixpkgs.nixlore.dev>
References: <525880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525880#pullrequestreview-4395063751
X-GitHub-Login: toyboot4e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, even though it's a breaking change, because no one was using it.

- [flake.nix](https://github.com/search?q=path%3A**%2Fflake.nix+online-judge-verify-helper&type=code): no use of `python3Packages.online-judge-verify-helper`
- [default.nix](https://github.com/search?q=path%3A**%2Fdefault.nix+online-judge-verify-helper&type=code): no use of `python3Packages.online-judge-verify-helper`

At least, very minor than I expected..

Reviewed-by: toyboot4e <toyboot4e@users.noreply.github.com>
