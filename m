From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.modules: small optimizations
Date: Wed, 10 Jun 2026 20:03:41 +0000
Message-ID: <517881.r4468430548@nixpkgs.nixlore.dev>
In-Reply-To: <517881@nixpkgs.nixlore.dev>
References: <517881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517881#pullrequestreview-4468430548
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The optimization looks very reasonable. 

About the justifications ("my bench", "my personal config", 87.4%) aren't reproducible or representative. they're measured on a single private workload and can't be verified or re-checked later.

Can you drop the hardcoded percentages from the code comments?, keeping only the qualitative "common case is all-option-decls" rationale as these numbers might drift and depend on "your bench" the exact figures can live in the PR description.
Instead of refering to "my bench" you could refer to: "A basic nixos configuration, as follows ..." 

About the properties I'd like to consult @roberth to ask if processing order matters, since i've not really been bothered about this until now.
