From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] joplin-cli: migrate from nodePackages
Date: Tue, 04 Nov 2025 19:15:47 +0000
Message-ID: <457963.c3487654018@nixpkgs.nixlore.dev>
In-Reply-To: <457963@nixpkgs.nixlore.dev>
References: <457963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457963#issuecomment-3487654018
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good overall, builds and works for me. +1 for calling it `joplin-cli`.
> 
> Maybe some parts of this could be shared with `joplin-desktop`? Everything before buildPhase seems to be the same. Dependency installation could also be shared, it seems to just be using `joplin` vs `@joplin/app-desktop` workspaces.

It could maybe be shared in the future, but right now I'm just focused on making sure that things are migrated from nodePackages. ATM I think this is also fairly maintainable, but maybe they could become a single combined package in the future. I'll leave that up to other folks though, since that's not the focus of my work atm. Good idea!
