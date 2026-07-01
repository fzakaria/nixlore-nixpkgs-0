From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aaaaxy: update to 1.8.34 and add Darwin support
Date: Wed, 01 Jul 2026 19:20:49 +0000
Message-ID: <521773.c4859304650@nixpkgs.nixlore.dev>
In-Reply-To: <521773@nixpkgs.nixlore.dev>
References: <521773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521773#issuecomment-4859304650
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got a hash mismatch:

```
 hash mismatch in fixed-output derivation '/nix/store/grq2qg6jffzv4gaww28n6xx0hvszl73s-aaaaxy-1.7.61-go-modules.drv':
           likely URL: (unknown)
            specified: sha256-WfaXUYJsl3UTNNRCB6bfM9lEz4A/3vE6qW8UiJod8hg=
                  got: sha256-MOOeR8ElS8T9MNB+0eZdwfS/xiMTdUi979lZ1suPyTY=
        expected path: /nix/store/651hd6r282y11wyxra25bdgw8qm53zsr-aaaaxy-1.7.61-go-modules
             got path: /nix/store/fshm3hff0bybi4qpyy40xk4ias5gfgjx-aaaaxy-1.7.61-go-modules
```
