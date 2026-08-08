From: "H4K0N42" <H4K0N42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noriskclient-launcher-unwrapped: 0.6.22 -> 0.6.24
Date: Sat, 08 Aug 2026 13:36:25 +0000
Message-ID: <531235.c5226338973@nixpkgs.nixlore.dev>
In-Reply-To: <531235@nixpkgs.nixlore.dev>
References: <531235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531235#issuecomment-5226338973
X-GitHub-Login: H4K0N42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

noriskclient-launcher-0.6.24 is broken in stable and unstable nixpkgs
```
[hagen@notoast:~/H4.files/nix/desktop/system]$ nix build nixpkgs#noriskclient-launcher-unwrapped

[hagen@notoast:~/H4.files/nix/desktop/system]$ nix build nixpkgs#noriskclient-launcher
error: Cannot build '/nix/store/h4k1554ias8lr6f747rq5zvsjljl3gph-noriskclient-launcher-0.6.24.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/p9p0zgj1v1y5adfa5zahscr70r53cn7b-noriskclient-launcher-0.6.24
       Last 1 log lines:
       > /nix/store/mir487c87sbpllygc0wxqvc96bhajyqy-wrap-gapps-hook/nix-support/setup-hook: line 67: wrapGAppsHookHasRunForOutput: bad array subscript
       For full logs, run:
         nix log /nix/store/h4k1554ias8lr6f747rq5zvsjljl3gph-noriskclient-launcher-0.6.24.drv

[hagen@notoast:~/H4.files/nix/desktop/system]$ nix log /nix/store/h4k1554ias8lr6f747rq5zvsjljl3gph-noriskclient-launcher-0.6.24.drv
/nix/store/mir487c87sbpllygc0wxqvc96bhajyqy-wrap-gapps-hook/nix-support/setup-hook: line 67: wrapGAppsHookHasRunForOutput: bad array subscript
```
