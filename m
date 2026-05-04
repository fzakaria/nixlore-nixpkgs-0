From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python2: remove from top level, isolate to resholve
Date: Mon, 04 May 2026 02:11:48 +0000
Message-ID: <516241.c4367804066@nixpkgs.nixlore.dev>
In-Reply-To: <516241@nixpkgs.nixlore.dev>
References: <516241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516241#issuecomment-4367804066
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While latest pypy still supports 2.7 i think its a good idea remove it simultaneously with python 2.7

> now pypy = pypy3 = pypy311;

It was stale description, i removed pypy alias in  one of the recent pushes, fixed
