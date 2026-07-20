From: "mcbarton" <mcbarton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus-cpp: init at 0.10.0
Date: Mon, 20 Jul 2026 14:21:58 +0000
Message-ID: <537184.c5023316441@nixpkgs.nixlore.dev>
In-Reply-To: <537184@nixpkgs.nixlore.dev>
References: <537184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537184#issuecomment-5023316441
X-GitHub-Login: mcbarton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh I was hoping to finish the discussion on this idea:
> 
> [#537184 (comment)](https://github.com/NixOS/nixpkgs/pull/537184#discussion_r3524693301)

@thomasjm my apologies for my slow response. For now your choices for kernels are ok as is, because as you say, the number of combinations grows rapidly. 

This Jupyter enhancement proposal is how this issue is planned to be fixed https://github.com/jupyter/enhancement-proposals/pull/87/changes#diff-e57b5913411f3a98d87cffca3c553a1a3125662fdfbcdad4ad4022c32be6f89f (its been accepted and now just a case of waiting for it to implemented. I have no idea what the planned timeline for its implementation is.). Long story short, the user in the future will be given a form to fill out in the future with options for the c and c++ kernels for the standard, whether it needs to include openmp, cuda, python interoperability, etc.
