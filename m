From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] nodePackages.coc-*: migrate from nodePackages
Date: Thu, 06 Nov 2025 19:18:04 +0000
Message-ID: <458970.r3430101250@nixpkgs.nixlore.dev>
In-Reply-To: <458970@nixpkgs.nixlore.dev>
References: <458970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458970#pullrequestreview-3430101250
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Got a hash mismatch, otherwise, other wise the changes are good to merge.

```
error: build of '/nix/store/110qv4xf5ldbr6nd2wbskvfj4imhx441-coc-jest-1.1.5-unstable-2025-04-19-npm-deps.drv' on 'ssh://builder@hetzner' failed: hash mismatch in fixed-o…
           likely URL: (unknown)
            specified: sha256-15NbuJ5GZPhsnWz94we3O+6Bv565RAVrRdqk0edK2Aw=
                  got: sha256-4X6lmblZnAF+4ZmrWYwfigO90Ah7I+B4tbMpFrguxMU=
        expected path: /nix/store/z6znfb4vd0336rkj38w301x47ssq523b-coc-jest-1.1.5-unstable-2025-04-19-npm-deps
             got path: /nix/store/80qvpvg5d5c17liaq0m8a5fh4bja5ail-coc-jest-1.1.5-unstable-2025-04-19-npm-deps
```
