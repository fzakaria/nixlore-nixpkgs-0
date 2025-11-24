From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: mark as broken haskellPackages last successful Hydra build from 2015 to 2024
Date: Mon, 24 Nov 2025 17:21:48 +0000
Message-ID: <459465.c3571909098@nixpkgs.nixlore.dev>
In-Reply-To: <459465@nixpkgs.nixlore.dev>
References: <459465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459465#issuecomment-3571909098
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Due to the huge number of packages in haskell packages, I don't think marking these as broken manually will be maintainable. I think any effort spent should be towards an automated solution instead.

I agree, but at the same time we have those packages just consuming Hydra resources without reason. So in my opinion we should merge the current PR and work in a way to automate the solution.

But I am not a Haskell maintainer so I will defer the decision for those who maintain it.
