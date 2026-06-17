From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-26.05 iteration 1 - 2026-06-06
Date: Wed, 17 Jun 2026 01:58:39 +0000
Message-ID: <528906.c4725212840@nixpkgs.nixlore.dev>
In-Reply-To: <528906@nixpkgs.nixlore.dev>
References: <528906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528906#issuecomment-4725212840
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [x]  `python3Packages.cfn-lint` fails some tests
>       [hydra.nixos.org/build/331245006/nixlog/2/tail](https://hydra.nixos.org/build/331245006/nixlog/2/tail)
>       (all platforms, both Python versions)
>       It blocks hundreds of jobs, maybe something like a thousand.
>       There's no .meta.maintainers.
>       Updating (even a bit) seems hard, as it starts to require high versions of various dependencies which we do not have ([upstream](https://github.com/aws-cloudformation/cfn-lint/releases) is running dependabot).
```
252225814ab5f11143a02e8aad9459c2d9f498cd is the first bad commit
commit 252225814ab5f11143a02e8aad9459c2d9f498cd (HEAD)
Author: Antoine du Hamel <duhamelantoine1995@gmail.com>
Date:   Thu May 21 15:20:19 2026 +0200

    nodejs_24: 24.15.0 -> 24.16.0
    
    (cherry picked from commit e9b7cf21331391509ae684ab5530fd43373dbd0c)

 pkgs/development/web/nodejs/v24.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)
```
