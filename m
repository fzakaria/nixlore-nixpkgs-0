From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssl: 3.0.19 -> 3.0.20, 3.5.5 -> 3.5.6, 3.6.1 -> 3.6.2
Date: Wed, 15 Apr 2026 23:29:58 +0000
Message-ID: <507974.c4256375360@nixpkgs.nixlore.dev>
In-Reply-To: <507974@nixpkgs.nixlore.dev>
References: <507974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507974#issuecomment-4256375360
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to fix both openssl tests, but
```
       > out/Release/node /build/node-v24.14.1/test/parallel/test-fileurltopathbuffer.js
       > out/Release/node /build/node-v24.14.1/test/parallel/test-fs-readdir-ucs2.js
```
are still failing.

These are actualy related to my local zfs setup...
