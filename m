From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superfile: 1.3.3 -> 1.6.0
Date: Tue, 08 Sep 2026 14:04:57 +0000
Message-ID: <546443.c5586404914@nixpkgs.nixlore.dev>
In-Reply-To: <546443@nixpkgs.nixlore.dev>
References: <546443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546443#issuecomment-5586404914
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spydragon:
>but uhh, how long does the process normally take

It's variable, but usually from a couple days to a couple weeks.  This one is definitely on the extreme end of the waiting-time distribution.

>what exactly are we waiting on?

As of 8/13, one of the tests was still failing on Darwin builds.  The logs aren't super helpful as to why, so the test can either be disabled or investigated further (which might be better if it was passing before).  ~~Maybe something else has changed and it will work now.~~

>(I see the progress meter, but seeing how it's been idling for more than a few months, I'm not really sure I understand it.)

Sometimes things do move slow around here.  There's lots of new PRs every day, so it can be hard for people to keep track of individual ones, especially from months ago.
