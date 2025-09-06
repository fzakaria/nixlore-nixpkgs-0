From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Sat, 06 Sep 2025 03:47:15 +0000
Message-ID: <433247.c3260335078@nixpkgs.nixlore.dev>
In-Reply-To: <433247@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#issuecomment-3260335078
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree with python3Packages.{trianglesolver,lib3mf}. They are easy to verify and get merged by other commiter if moved to a seperate PR.
> 
> 
> 
> The main argument is about building python3Packages.cadquery-ocp.
> 
> The recipe has two intermediate derivation and additional source from [ocp-build-system](https://github.com/CadQuery/ocp-build-system). I think we should refine python3Packages.cadquery-ocp in a seperate PR.

I'm not opposed to splitting this up into multiple PRs, but I'd like to emphasize that trianglesolver and lib3mf are not used elsewhere in nixpkgs. In my mind these derivations are a package deal; if for some reason we're unable to merge cadquery-ocp or build123d there won't be much of a reason to maintain their dependencies.

I'd also prefer to finish whatever changes you'd like across the whole set in this PR just so I'm not stuck with keeping three PRs synced. I won't have much bandwidth to keep up with these review cycles in the coming weeks. I'm happy to split things off once you're generally happy.
