From: "s-cerevisiae" <s-cerevisiae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pi-coding-agent: build with bun
Date: Fri, 02 Oct 2026 11:32:26 +0000
Message-ID: <558575.c5951466482@nixpkgs.nixlore.dev>
In-Reply-To: <558575@nixpkgs.nixlore.dev>
References: <558575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558575#issuecomment-5951466482
X-GitHub-Login: s-cerevisiae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maintainers simply need to reproduce the build within the nix environment

I haven't contributed to the nix ecosystem very much but I have to (gladly) say this is not the case. Package maintainers in various distros choose the best ways in their mind to package software, tweaking build configurations and patching the code to make them work better. And of course a large portion of packages in nixpkgs do exactly this.

I'm not in the position of picking a particular way of doing this especially since you did the work to port it. Just to voice my personal opinion here as I'm *very* unwilling to have bun in my environment, and Imo it's better to be run with nodejs.
