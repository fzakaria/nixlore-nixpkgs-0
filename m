From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.9.1 -> 2.10.0
Date: Mon, 28 Sep 2026 15:07:58 +0000
Message-ID: <566932.c5872763717@nixpkgs.nixlore.dev>
In-Reply-To: <566932@nixpkgs.nixlore.dev>
References: <566932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566932#issuecomment-5872763717
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@booxter I tried to relax node as you said, but the packages just do not build, see above. I have to revert it.

In the [logs](https://github.com/staticdev/nixpkgs-review-gha/actions/runs/36438545724/job/108982799675) of nixpkgs-review there is:

```
  error: Cannot build '/nix/store/717z44kzcblzmlsdp0qjq3y22js49mal-aurral-2.10.0.drv'.
         Reason: 1 dependency failed.
         Output paths:
           /nix/store/k68j70pqwnwy958dcrljypgyjhmag8kw-aurral-2.10.0
  error: Cannot build '/nix/store/9nd4bpzxqymii0l9wv01xgvf7k65f7ic-review-shell.drv'.
         Reason: 1 dependency failed.
         Output paths:
           /nix/store/vpii3r7z0pjjpfcmly7j4ml4zkjixm31-review-shell
  1 package failed to build:
  aurral
  
  error: build log of '/nix/store/717z44kzcblzmlsdp0qjq3y22js49mal-aurral-2.10.0.drv^*' is not available
```
