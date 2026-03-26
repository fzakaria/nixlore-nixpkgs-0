From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.atomman: fix build
Date: Thu, 26 Mar 2026 22:58:52 +0000
Message-ID: <503614.r4017886271@nixpkgs.nixlore.dev>
In-Reply-To: <503614@nixpkgs.nixlore.dev>
References: <503614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503614#pullrequestreview-4017886271
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This](https://hydra.nixos.org/build/322403997) is a symfc build failure, isn't it? FWICT, atomman doesn't directly depend on spglib, only transitively.

And the `ModuleNotFoundError: No module named 'spglib.spglib'` was fixed in symfc 1.6.1:
- #503512
- [Upstream commit](https://github.com/symfc/symfc/commit/d74870e69b7f370c6e642de5697618864e66b99d) that I think fixed it
