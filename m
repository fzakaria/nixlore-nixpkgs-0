From: "srfsh" <srfsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop: does not honor system theme preference anymore
Date: Thu, 28 May 2026 15:53:05 +0000
Message-ID: <524852.c4565870987@nixpkgs.nixlore.dev>
In-Reply-To: <524852@nixpkgs.nixlore.dev>
References: <524852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524852#issuecomment-4565870987
X-GitHub-Login: srfsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it work on the current stable branch? It has the same version as beta so it shouldn't make a difference unless you were using `-bin` variant before.

I was indeed using the -bin variant, but I have tested the individual version bump commits and the commit I linked causes the issue I described. I tried to track down the issue within signal, but things got pretty messy. As far as I can tell, there had some changed within both of signal and electron that could trigger this (possibly chromium too). I didn't have much more time to tackle the issue any further (exam week).
