From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsl: 2.8 -> 2.9, cleanup
Date: Mon, 07 Dec 2026 22:32:24 +0000
Message-ID: <596730.c7498231868@nixpkgs.nixlore.dev>
In-Reply-To: <596730@nixpkgs.nixlore.dev>
References: <596730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596730#issuecomment-7498231868
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also think the Sage build might have been a fluke- I built Sage on top this updated GSL and tried to catch all the tests that might fail because of GSL with
```bash
sage -t --long $(grep -lR -- gsl $(find $sage_src/src/sage/ -name '*.py' -or -name '*.pxd'))
```
but they all passed.  Maybe @collares can say something more concrete?
