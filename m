From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 6.5.3 -> 6.5.4
Date: Mon, 28 Sep 2026 09:37:30 +0000
Message-ID: <566948.c5867334898@nixpkgs.nixlore.dev>
In-Reply-To: <566948@nixpkgs.nixlore.dev>
References: <566948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566948#issuecomment-5867334898
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have they force-pushed it in the meantime?
```
$ nix build -f. xpra.src
error: hash mismatch in fixed-output derivation '/nix/store/h3dpb6aibnkghhsdjv9q7nsqnivgmlmm-source.drv':
         specified: sha256-OXcZs2bt+ub59buDkw56A3gfOnDHSYP7RBAFOBvwrKY=
            got:    sha256-TXqnheJjq3WZZffbEPjS5/u/02OlJkDJ9IqyCabYr1E=
```
https://hydra.nixos.org/build/347078593
