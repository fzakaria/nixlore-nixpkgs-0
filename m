From: "spacewulf" <spacewulf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: orca-slicer: Crashes and No preview
Date: Mon, 06 Jul 2026 16:44:20 +0000
Message-ID: <513195.c4895344538@nixpkgs.nixlore.dev>
In-Reply-To: <513195@nixpkgs.nixlore.dev>
References: <513195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513195#issuecomment-4895344538
X-GitHub-Login: spacewulf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also getting `free(): invalid size` with 2.4.1 using the current `nixos-unstable`. I think the mentioned PRs in this thread have already been merged in, but if there's anything else that needs testing, I can build locally. Thanks.

I've had that issue a few times, but it very well could be separate causes. When I first encountered that issue, I found swapping out the OrcaSlicer.conf inside your XDG config directory  with a blank one would 'solve' the issue. When I encountered it, swapping the language from `en` to `en_US` worked for me.
