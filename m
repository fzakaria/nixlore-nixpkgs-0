From: "MegaManSec" <MegaManSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gixy: 0.1.21 -> 0.13.0; RFC: switch to maintained fork
Date: Tue, 19 May 2026 22:27:14 +0000
Message-ID: <471466.c4492588483@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466#issuecomment-4492588483
X-GitHub-Login: MegaManSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

generally speaking the traceback is not from a deliberate design decision to hard fail on an invalid config, but rather a "if you send an invalid config to the program, don't expect it to work". 

It's possible to fix the few cases where that same IndexError can occur though; but I'm not sure if that's really the best thing to do, since it may imply to a user that Gixy-Next can also act as a real syntax checker. I'm not sure that's a can of worms I really want to open, because I don't think I can truly guarantee such a syntax checker. It may also mask bugs in Gixy-Next which would be better to be hit and reported, than hidden (maybe) and not reported.

Is it a problem for you guys?
