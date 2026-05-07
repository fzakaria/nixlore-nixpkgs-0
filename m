From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beets is Vulnerable to XSS
Date: Thu, 07 May 2026 10:07:08 +0000
Message-ID: <517172.c4396169857@nixpkgs.nixlore.dev>
In-Reply-To: <517172@nixpkgs.nixlore.dev>
References: <517172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517172#issuecomment-4396169857
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not going to backport all the beets related changes done on branch master less then a month before the next release - they are too many and they are breaking. I'm going to mark a known vulnerability. These 2 should fix this:

- https://github.com/NixOS/nixpkgs/pull/517614
- https://github.com/NixOS/nixpkgs/pull/517618
