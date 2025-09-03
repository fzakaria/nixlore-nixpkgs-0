From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] petsc: 3.23.5 -> 3.23.6
Date: Wed, 03 Sep 2025 08:58:43 +0000
Message-ID: <439571.c3248326872@nixpkgs.nixlore.dev>
In-Reply-To: <439571@nixpkgs.nixlore.dev>
References: <439571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439571#issuecomment-3248326872
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @sheepforce have you considered maintain the fork of petsc with parmetis enabled in nixos-qchem.

Hm, I've thought about that but decided against. We only really do computational chemistry in NixOS-Q**Chem** (originally only quantum chemistry, but scope became a bit wider over time). Pflotran is for geophysics and admittedly I have no idea about geophysics. I've packaged that one for some of our geophysics people in Jena university, so that these guys may use it on our HPC clusters. But it does not fit the scope of NixOS-QChem.
