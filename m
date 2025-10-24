From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: CRAN and BioC update
Date: Fri, 24 Oct 2025 08:30:30 +0000
Message-ID: <455157.c3441806041@nixpkgs.nixlore.dev>
In-Reply-To: <455157@nixpkgs.nixlore.dev>
References: <455157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455157#issuecomment-3441806041
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > we usually bump after a new R release which is planned for next week.
> 
> That's great. I couldn't figure out a schedule from the [Manual](https://nixos.org/manual/nixpkgs/stable/#r) etc.

I meant R release, you can find the release schedule on their homepage: https://www.r-project.org/


> https://github.com/rstats-on-nix/nixpkgs/tree/2025-10-24 is cool. Thank you very much.

Sure thing! I’ve been using this fork for my development environments that I generate via rix: https://docs.ropensci.org/rix/

> So, should I close this MR?

I believe so, yes, as we usually also open against the `r-updates` branch and not master.
