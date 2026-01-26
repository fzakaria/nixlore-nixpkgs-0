From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-vlsi: fix build failure with -D_FORTIFY_SOURCE
Date: Mon, 26 Jan 2026 15:33:21 +0000
Message-ID: <483019.c3800222563@nixpkgs.nixlore.dev>
In-Reply-To: <483019@nixpkgs.nixlore.dev>
References: <483019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483019#issuecomment-3800222563
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I believe the order to make it all work should be: or-tools: #483150 magic-vlsi: #483019 librelane: #483605 After that I could reevaluate my other pulls, verilator, klayout, abc and the magic update.
> 
> If this is the right order, why should be merge this one first?

Actually there is no order, both fixes are independent and both are necessary for librelane. Sorry for the confusion.
