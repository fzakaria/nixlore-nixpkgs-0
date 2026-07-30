From: "HugoMartel" <HugoMartel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Thu, 30 Jul 2026 21:16:53 +0000
Message-ID: <544993.c5136355303@nixpkgs.nixlore.dev>
In-Reply-To: <544993@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#issuecomment-5136355303
X-GitHub-Login: HugoMartel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also:
> 
> ```
> $ nix-instantiate --eval -A rocqPackages.rocqide-server.version
> "dev"
> ```
> 
> Seems wrong, though I'm not sure if this is an actual issue or just a Rocq packaging quirk. But the `mathcomp-field.version` is `"2.5.0"`, so I'm assuming the former.

Yes, I am currently playing around with the `coq-nix-toolbox` for this, I feel this is related to not having the `release` attribute set in the mkRocqDerivations, I tried to import them from `rocq-core` but that didn't work.

Il'l look into it further
