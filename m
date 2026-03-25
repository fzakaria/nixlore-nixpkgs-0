From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnutar: enable strictDeps, cleanup
Date: Wed, 25 Mar 2026 07:02:46 +0000
Message-ID: <503199.c4124258346@nixpkgs.nixlore.dev>
In-Reply-To: <503199@nixpkgs.nixlore.dev>
References: <503199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503199#issuecomment-4124258346
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ping @NixOS/nixpkgs-vet I'm not sure why the CI is failing.

Here's the relevant log:

```
building '/nix/store/5m4cbgc1pkfb8jz3yx8yal0wx0ngfnmm-nixpkgs-vet.drv'...
- pkgs.gnutar: This attribute is defined using `_internalCallByNamePackageFile`, which is an internal function not intended for manual use.
This PR introduces the problems listed above. Please fix them before merging, otherwise the base branch would break.
error: Cannot build '/nix/store/5m4cbgc1pkfb8jz3yx8yal0wx0ngfnmm-nixpkgs-vet.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/xa48d20zhv26s42b990yn79b9sa9bcax-nixpkgs-vet
       Last 2 log lines:
       > - pkgs.gnutar: This attribute is defined using `_internalCallByNamePackageFile`, which is an internal function not intended for manual use.
       > This PR introduces the problems listed above. Please fix them before merging, otherwise the base branch would break.
       For full logs, run:
         nix log /nix/store/5m4cbgc1pkfb8jz3yx8yal0wx0ngfnmm-nixpkgs-vet.drv
```
