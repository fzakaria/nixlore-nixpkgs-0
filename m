From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiv2: fix i686-linux build
Date: Thu, 03 Sep 2026 08:04:17 +0000
Message-ID: <538986.c5522576942@nixpkgs.nixlore.dev>
In-Reply-To: <538986@nixpkgs.nixlore.dev>
References: <538986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538986#issuecomment-5522576942
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me the current diff seems to fix only one of four failing tests. (applying this PR atop nixpkgs master)

 I cannot reproduce this with this PR applied to current nixpkgs master. A forced i686 rebuild passes all five CTest suites, including all 533 tests in lensTests. Without the patch, 28 of those tests fail. Which four tests are failing for you?

I’ll mark this PR as draft until we understand the discrepancy.
