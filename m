From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.qasync: don't propagate pyqt5, use pyqt6 for checks
Date: Tue, 10 Mar 2026 11:23:15 +0000
Message-ID: <498437.c4030669436@nixpkgs.nixlore.dev>
In-Reply-To: <498437@nixpkgs.nixlore.dev>
References: <498437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498437#issuecomment-4030669436
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the `orange-canvas-core` build. The `openfreebuds` package have a different issue and should be address in a different PR:
```
       > Checking runtime dependencies for openfreebuds-0.17.1-py3-none-any.whl
       >   - pillow<12.0.0,>=11.0.0 not satisfied by version 12.1.0
 ```
