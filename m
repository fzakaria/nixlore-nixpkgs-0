From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authelia: 4.39.27 -> 4.39.28
Date: Thu, 08 Oct 2026 15:09:53 +0000
Message-ID: <568805.c6062901356@nixpkgs.nixlore.dev>
In-Reply-To: <568805@nixpkgs.nixlore.dev>
References: <568805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568805#issuecomment-6062901356
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pnpm hash isn't matching for me after this change:

```
error: build of '/nix/store/kxriabw5xkpn4fr2zp3plig5bjmaqk43-authelia-web-pnpm-deps.drv' on 'ssh-ng://152.53.116.186' failed: hash mismatch in fixed-output derivation '/nix/store/kxriabw5xkpn4fr2zp3plig5bjmaqk43-authelia-web-pnpm-deps.drv':
           likely URL: (unknown)
            specified: sha256-B/Au9YICuRM6+J4DojFbXf2IEWC+j1jRsU68nn08Puk=
                  got: sha256-YUInqRclRdnMzxfJKuVdXwKaRzJd9sFu16dxCAgVJI8=
        expected path: /nix/store/x8cwd6d0sbwn9dqinhxnl0i4586psn7s-authelia-web-pnpm-deps
             got path: /nix/store/01xhvzq2agzaz2va900kqb218fnqfhc8-authelia-web-pnpm-deps
error: builder for '/nix/store/kxriabw5xkpn4fr2zp3plig5bjmaqk43-authelia-web-pnpm-deps.drv' failed on remote builder
```
