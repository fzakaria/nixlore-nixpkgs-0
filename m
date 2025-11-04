From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] equibop: 2.1.7 -> 3.1.7
Date: Tue, 04 Nov 2025 22:14:11 +0000
Message-ID: <456790.c3488194498@nixpkgs.nixlore.dev>
In-Reply-To: <456790@nixpkgs.nixlore.dev>
References: <456790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456790#issuecomment-3488194498
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I had to override its outputHash to sha256-EHufreIumqHAEf/SB85+XOGd9Ef5025o31jRH5VEZO0= in order for it to build

This is concerning, I am presently getting `sha256-0wANnIQYFPVIJG15NKJBPzvtoqZ+3ckFDAWAzy+dCBk=`.
I suspect the module's drv isn't reproducible :/

edit: I think I might have fixed the hash issue, ~~will force push after testing the update script~~ (update script throws an error at a completely random place I can't debug)
