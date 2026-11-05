From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] maintainers/teams: document evolution and split of cuda team
Date: Thu, 05 Nov 2026 16:25:00 +0000
Message-ID: <583373.c6663230362@nixpkgs.nixlore.dev>
In-Reply-To: <583373@nixpkgs.nixlore.dev>
References: <583373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583373#issuecomment-6663230362
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not against the creation of a new team per se, but why aren't you creating a new team with a clearly different name, and without overtaking the existing maintainance currently attributed to lib.maintainers.cuda ? The way nixpkgs works where changes are driven by consensus, I wouldn't be opposed to having another team covering accelerated computing in general, with maintainership over relevant parts of nixpkgs, and, if necessary, co-maintainership over some sub-parts with the CUDA team. 

The way this PR is currently structured is less clear than that, with two teams having "CUDA" in their name (if you care about the broader ecosystem of accelerated computing maybe you don't need CUDA in your team name), and with that new team inheriting all the maintainership. I know you see it as the "Foundation CUDA team" being the new team, but I am not sure this distinction is *that* interesting to the rest of the community.
