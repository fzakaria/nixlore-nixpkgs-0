From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.python-ldap: fix build
Date: Mon, 23 Mar 2026 09:51:44 +0000
Message-ID: <501919.c4109333418@nixpkgs.nixlore.dev>
In-Reply-To: <501919@nixpkgs.nixlore.dev>
References: <501919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501919#issuecomment-4109333418
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Linux failures are unrelated
- Cannot reproduce the darwin failures, I'm guessing GHA or sandboxing shenanigans
  - Plus, Hydra [doesn't seem to have a problem](https://hydra.nixos.org/eval/1823753?filter=python-ldap&compare=1823743) building `python313Packages.python-ldap` on darwin (`master`) and I doubt the vendored patch would change that 🤔
