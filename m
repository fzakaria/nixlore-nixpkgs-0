From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix build with latest OpenSSL
Date: Thu, 03 Sep 2026 22:02:57 +0000
Message-ID: <559648.c5532724435@nixpkgs.nixlore.dev>
In-Reply-To: <559648@nixpkgs.nixlore.dev>
References: <559648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559648#issuecomment-5532724435
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it work for you? (This is 24.x)

```
       > applying patch /nix/store/sl3xaywr8ndkfdpiws8ccw7wdrhj7qb4-28b571c38af5631b95e993258764caa3604c3fca.patch?full_index=1
       > patching file test/parallel/test-crypto-authenticated.js
       > Hunk #1 FAILED at 801.
       > 1 out of 1 hunk FAILED -- saving rejects to file test/parallel/test-crypto-authenticated.js.rej
```
