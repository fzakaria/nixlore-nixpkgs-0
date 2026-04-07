From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [release-25.11] nix: apply patches for GHSA-g3g9-5vj6-r3gj
Date: Tue, 07 Apr 2026 19:10:55 +0000
Message-ID: <507681.c4201557551@nixpkgs.nixlore.dev>
In-Reply-To: <507681@nixpkgs.nixlore.dev>
References: <507681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507681#issuecomment-4201557551
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix_2_32` doesn't build here as the functional-tests fail.
> 
> ```
>        >
>        > Summary of Failures:
>        >
>        > 187/205 nix-functional-tests:local-overlay-store / stale-file-handle        FAIL            0.54s   exit status 1
>        >
> ```

know issue: https://github.com/NixOS/nix/pull/15572 , unrelated to this change.
