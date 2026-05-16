From: "Kisel13" <Kisel13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: filter-repo options
Date: Sat, 16 May 2026 13:13:12 +0000
Message-ID: <506051.c4466949656@nixpkgs.nixlore.dev>
In-Reply-To: <506051@nixpkgs.nixlore.dev>
References: <506051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506051#issuecomment-4466949656
X-GitHub-Login: Kisel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hi! apologies for the slow reply - life has been busy and whatnot lately (moving apartment and whatnot), this one slipped through the cracks is there a benefit to this over letting the user add to environment.systemPackages? or other modules that have similar options where an enable flag just adds a package? otherwise i'd be a bit worried this just abstracts for abstraction's sake - if there was some intercoupling there i could see an argument i suppose, but yeah i did see this pr before and i've given it a little thought, and i'm a bit sceptical that it's worth the churn. like, if filterrepo was actually an addon for git and not a separate binary i could see it, but yeah. what's your take on it?

Actually I think that this change will make configurations a little bit more clean... And git-lfs is also a separete binary program. So yeah... It _looks_ like "abstracts for abstraction's sake" but less packages added in systemPackages is always cool, and if we can add an option, maybe we shoud do it
