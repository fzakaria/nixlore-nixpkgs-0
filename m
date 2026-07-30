From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.scipy
Date: Thu, 30 Jul 2026 09:10:39 +0000
Message-ID: <547063.c5128825710@nixpkgs.nixlore.dev>
In-Reply-To: <547063@nixpkgs.nixlore.dev>
References: <547063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547063#issuecomment-5128825710
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this a duplicate of [#533557](https://github.com/NixOS/nixpkgs/issues/533557)?

I don't think so, that issue refers to different tests that fail, and on different build platform and Scipy version.

> Does [#533691](https://github.com/NixOS/nixpkgs/pull/533691) change anything about the build failure?

This PR has reached branch master, and indeed now I notice that this issue refers to Nixpkgs at `26.11.20260525.f9d8b65` which is f9d8b65950353691ab56561e7c73d2e1063d810b , and at that commit scipy is at 1.17.1 . However, I just checked on current master - 579fa02c47371f348efda0af20b62be9e76bed7a and `python312Packages.scipy` test suite fails too with the exact same failure as reported here. Let's continue with https://github.com/NixOS/nixpkgs/pull/547098 .
