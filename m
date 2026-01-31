From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchFrom{Forgejo,Codeberg}: init, treewide: fetchFromGitea -> fetchFromCodeberg, docs
Date: Sat, 31 Jan 2026 11:20:15 +0000
Message-ID: <483216.c3828173218@nixpkgs.nixlore.dev>
In-Reply-To: <483216@nixpkgs.nixlore.dev>
References: <483216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483216#issuecomment-3828173218
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > (Slightly related: in another PR `programs.forgejo-actions-runner`module would be nice that acts as `programs.gitea-actions-runner` with `programs.gitea-actions-runner.package = pkgs.forgejo-runner`, what do you think?)
> 
> I think it's a wonderful idea, and probably reasonably easy to implement given that options don't store their original path in their attributes. I'll attempt this in another PR.

#485596
