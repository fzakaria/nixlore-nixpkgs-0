From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rust-script: add acuteaangle to maintainers, add missing dependency, refactor
Date: Mon, 22 Dec 2025 18:33:31 +0000
Message-ID: <469442.c3683489530@nixpkgs.nixlore.dev>
In-Reply-To: <469442@nixpkgs.nixlore.dev>
References: <469442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469442#issuecomment-3683489530
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gmvar
Odd, that _should_ be fixed by 62c8bad438591194bca2621be0bd91ab19240753 in this PR.

Can you double-check that the version from this PR is being tested?

The following successfully outputs `3` on my system:
```shell
nix-shell --pure -I 'nixpkgs=https://github.com/NixOS/nixpkgs/archive/0b0a7f4b6bb97788c8e4d8ec42973b5bd73d4afb.tar.gz' -p rust-script --run "rust-script --force --expr '1+2'"
```
