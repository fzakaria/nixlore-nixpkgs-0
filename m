From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xla: init at unstable-2025-01-21
Date: Wed, 28 Jan 2026 20:02:53 +0000
Message-ID: <483141.c3813611835@nixpkgs.nixlore.dev>
In-Reply-To: <483141@nixpkgs.nixlore.dev>
References: <483141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483141#issuecomment-3813611835
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm weird:
```
nixpkgs on  samuela/xla took 2s
❯ git log --oneline -1
8328efdc3b40 (HEAD -> samuela/xla, fork/samuela/xla) xla: init at 0-unstable-2025-01-21

nixpkgs on  samuela/xla
❯ nix-build -A xla
/nix/store/jkicby13ph3hmaq54jblhjrc68azznhg-xla-0-unstable-2025-01-21
```
when running with nixpkgs-review i am also seeing a failure, but the "got" hash on my system is different than yours:
```
error: hash mismatch in fixed-output derivation '/nix/store/7s676k3f9gv606wfk605syyyxpnwcxc4-xla-0-unstable-2025-01-21-deps.tar.gz.drv':
         specified: sha256-RAuLxFolfdibIBJbNZTC0evtsGNGW5K1BanyALzQg+s=
            got:    sha256-If9fdHcw6SFw4znvjyyD1pPZQLUm04QLb6sWXBW20x4=
```
something weird is afoot
