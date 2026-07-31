From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crossover: init at 26.3.0
Date: Fri, 31 Jul 2026 23:07:23 +0000
Message-ID: <464408.c5148206641@nixpkgs.nixlore.dev>
In-Reply-To: <464408@nixpkgs.nixlore.dev>
References: <464408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464408#issuecomment-5148206641
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure, if I'm helping with this, but based on your commit I've modified the application to have it ?fully? functioning using Deepseek V4 Flash 0731: https://github.com/Steinhagen/nix-crossover

It was more of a curiosity to see how well the new LLM model works and I kinda got carried away when testing it...
Nevertheless, I tried documenting all the changes that I did in the hope that will help anybody upstream this properly.
There are quite a number of issues with the licensing directory and how can that be integrated in NixOS, but overall it should be doable.

From my perspective, the application as is right now, is fully working (including the licensing part). If you'd like, I hope you can use it see what are the major pain points and properly implement an upstream version of it.

P.S.: I removed the darwin derivation because I don't have a machine and can't test it or use it. Like I mentioned, initially I changed it for my personal machine.

LATER EDIT: Since I'll use this for the forseable future, I've raised a home-manager pull request for it here: https://github.com/nix-community/home-manager/pull/9760
So far it works well for my system, but until more testing is done, that will be a draft request.
