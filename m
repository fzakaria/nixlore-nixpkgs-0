From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 4.27.0 -> 4.29.0
Date: Mon, 15 Dec 2025 13:46:39 +0000
Message-ID: <459026.c3655737161@nixpkgs.nixlore.dev>
In-Reply-To: <459026@nixpkgs.nixlore.dev>
References: <459026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459026#issuecomment-3655737161
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > We probably want to update to 4.28.1 .
> > 
> > 
> > Or to 4.29, even – I'd appreciate since I was hit by an unannounced API change by my domain provider that was just fixed in that version. Currently using an overlay
> 
> I have the same issue and therefore also require 4.29 to get it working again.
> 
> When will this get merged? GitHub shows two pending lego.passthru.tests for darwin which are scheduled to run in 8 days, is that correct? So we just wait for that to happen or how does this procedure work?

You can also use the overlay I posted in the lego issue: https://github.com/go-acme/lego/issues/2732#issuecomment-3587146713
