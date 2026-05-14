From: "mushrowan" <mushrowan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: filter-repo options
Date: Thu, 14 May 2026 21:33:10 +0000
Message-ID: <506051.c4454912505@nixpkgs.nixlore.dev>
In-Reply-To: <506051@nixpkgs.nixlore.dev>
References: <506051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506051#issuecomment-4454912505
X-GitHub-Login: mushrowan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi! apologies for the slow reply - life has been busy and whatnot lately (moving apartment and whatnot), this one slipped through the cracks
is there a benefit to this over letting the user add to environment.systemPackages? or other modules that have similar options where an enable flag just adds a package? otherwise i'd be a bit worried this just abstracts for abstraction's sake - if there was some intercoupling there i could see an argument i suppose, but yeah i did see this pr before and i've given it a little thought, and i'm a bit sceptical that it's worth the churn. like, if filterrepo was actually an addon for git and not a separate binary i could see it, but yeah. what's your take on it?
