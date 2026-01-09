From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coc-sumneko-lua: fix package-lock.json patch
Date: Fri, 09 Jan 2026 20:58:16 +0000
Message-ID: <477904.c3730547873@nixpkgs.nixlore.dev>
In-Reply-To: <477904@nixpkgs.nixlore.dev>
References: <477904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477904#issuecomment-3730547873
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > it seems a bit rough to bring in a ~1000 lines lockfile. Can this be fixed upstream and we update to an unstable release ? this package build failure came up in one of my nixpkgs-review
> 
> This release is the last commit made to the project. Also, there hasn't been a commit made in 2 years, so I'm skeptical of upstream fixing this. I also don't like bringing in a giant patch like this, but its the only way to make it work well to my knowledge.

I think it's worth opening a PR. Some maintainers still react to PRs into their old projects, especially if it's something as easy to review as a lockfile.
