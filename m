From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreoffice-stable: 26.2.5.2 -> 26.8.0.3
Date: Fri, 18 Sep 2026 19:48:43 +0000
Message-ID: <562239.c5735359824@nixpkgs.nixlore.dev>
In-Reply-To: <562239@nixpkgs.nixlore.dev>
References: <562239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562239#issuecomment-5735359824
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like Hydra is also running into a test failure on aarch64-linux: https://hydra.nixos.org/build/345880775
```
[_RUN_____] testMsWordCompTrailingBlanks_false::TestBody
file:///build/libreoffice-26.8.0.3/sw/qa/extras/uiwriter/data/MsWordCompTrailingBlanksFalse.odt:
/build/libreoffice-26.8.0.3/test/source/xmltesttools.cxx:235:testMsWordCompTrailingBlanks_false::TestBody
equality assertion failed
- Expected: 5
- Actual  : 7
- In <>, XPath '/root/page/body/txt[2]/SwParaPortion/SwLineLayout/child::*' number of nodes is incorrect

testMsWordCompTrailingBlanks_false::TestBody finished in: 229ms
```
