From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gst-python: fix installCheckPhase
Date: Wed, 03 Dec 2025 22:40:36 +0000
Message-ID: <466937.c3609149610@nixpkgs.nixlore.dev>
In-Reply-To: <466937@nixpkgs.nixlore.dev>
References: <466937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466937#issuecomment-3609149610
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > print verbose messages (to enable debugging)
> 
> Why should we do so on Hydra though?

@dotlambda I decided to remove the `--verbose` flag (and `--timeout-multiplier=0` as it's the default.)
