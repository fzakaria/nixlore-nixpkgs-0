From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Thu, 23 Oct 2025 10:02:39 +0000
Message-ID: <452306.c3436103943@nixpkgs.nixlore.dev>
In-Reply-To: <452306@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#issuecomment-3436103943
X-GitHub-Login: Acture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > Is there any way to extend the build time for ci so it doesn’t get cancelled?
> > > 
> > > 
> > > For ofborg, there's a way but I haven't seen much success in people asking for the time to be raised.
> > 
> > 
> > Do you think it's better to leave cc-wrapper untouched for now? So envs and most pkgs don't have to be rebuilt
> 
> No, it's fine if things timeout because Ofborg isn't reliable. We mostly care if it builds on Hydra and doesn't cause a channel blocker.

Is there anything that I could do to help move this forward?
