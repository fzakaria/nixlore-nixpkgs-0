From: "yazeed" <yazeed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proc-cli: init at 2.4.0
Date: Fri, 13 Nov 2026 08:44:42 +0000
Message-ID: <581248.c6848272728@nixpkgs.nixlore.dev>
In-Reply-To: <581248@nixpkgs.nixlore.dev>
References: <581248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581248#issuecomment-6848272728
X-GitHub-Login: yazeed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The packaging looks good but idk if this satisfies the usage req:
> 
> > How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small.
> 
> from: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package

@evanwporter Fair question. Here's where it's at:

- 77 GitHub stars (repo started in January)
- npm: 3,479 downloads last month
- PyPI: 416 downloads last month
- crates.io: 775 downloads
- GitHub release downloads: 3,802
- Docker Hub: 8,341 pulls (`yazeed/proc-cli` 1,484, `yazeed/proc` 6,857 (legacy codename))

It's also in pkgsrc, the AUR, Homebrew, Scoop, COPR, an apt repo and an Ubuntu PPA, with winget and FreeBSD in review. The release pipeline moves this PR to each new version and builds it with the tests, so it'll stay current.
