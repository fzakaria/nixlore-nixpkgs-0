From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weblate: Fix compilation and module test
Date: Wed, 23 Sep 2026 20:14:25 +0000
Message-ID: <565943.c5802201228@nixpkgs.nixlore.dev>
In-Reply-To: <565943@nixpkgs.nixlore.dev>
References: <565943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565943#issuecomment-5802201228
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I’ll add [WeblateOrg/weblate#21556](https://github.com/WeblateOrg/weblate/pull/21556) as it fixes a migration error I am having while deploying my server.
> 
> Only now understood this, looks like jumping over so many versions at once made the migrations fail? Sorry for that, good thing you catched that. Are you confident that the patch would fix migrations for people migrating from Weblate 2026.6.1 to 2026.9.1? Because that's gonna be relevant for people migrating from 26.05 to 26.11 in November.

Yes, the migration should happen properly. I was running 2026.6.1 on my server previously (I think) and the migration appear to work correctly. (I haven’t looked in details, that being said).
