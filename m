From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaiasky: init at 3.7.1
Date: Sat, 07 Feb 2026 22:04:10 +0000
Message-ID: <477262.c3865600813@nixpkgs.nixlore.dev>
In-Reply-To: <477262@nixpkgs.nixlore.dev>
References: <477262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477262#issuecomment-3865600813
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477262`
Commit: `8b876ef66e1d6d4bbded847fcd71e2b919572fdc`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- gaiasky

    ```
        error: Cannot build '/nix/store/hpmh532ccvc4y1c23nm0rl7426qri9cl-gaiasky-3.7.1.drv'.
           Reason: 1 dependency failed.
           Output paths:
             /nix/store/68vvx7648q703qm1gpgc1r4jq14vk46c-gaiasky-3.7.1
    error: Cannot build '/nix/store/2bsg8ssrpsnp97blbbl7vgknnkmjjf8n-review-shell.drv'.
           Reason: 1 dependency failed.
           Output paths:
             /nix/store/5f47ix3m4rqv6pzl85mr6d2mh2j55ya1-review-shell
    ┏━ 3 Errors:
    ┃ error: Cannot build '/nix/store/2bsg8ssrpsnp97blbbl7vgknnkmjjf8n-review-shel…
    ┃        Reason: 1 dependency failed.
    ┃        Output paths:
    ┃          /nix/store/5f47ix3m4rqv6pzl85mr6d2mh2j55ya1-review-shell
    ┃ error: Cannot build '/nix/store/hpmh532ccvc4y1c23nm0rl7426qri9cl-gaiasky-3.7…
    ┃        Reason: 1 dependency failed.
    ┃        Output paths:
    ┃          /nix/store/68vvx7648q703qm1gpgc1r4jq14vk46c-gaiasky-3.7.1
    ┃ error: hash mismatch in fixed-output derivation '/nix/store/6sm2y3gqps1aw976…
    ┃          specified: sha256-8dKILdMWICgmWY/yxZ29tgVjVKCvHgrU2lgy6Q/myjk=
    ┃             got:    sha256-UAVuivkeF234hoUyfCv7depspr3dyoyzYJDD0mKGAr4=
    ```
