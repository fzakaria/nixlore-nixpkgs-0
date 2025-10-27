From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: fix build on Darwin by preferring frameworks
Date: Mon, 27 Oct 2025 07:07:34 +0000
Message-ID: <455458.c3449807637@nixpkgs.nixlore.dev>
In-Reply-To: <455458@nixpkgs.nixlore.dev>
References: <455458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455458#issuecomment-3449807637
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on aarch64-darwin which fixes all qt GUI packages on my darwin profile. Please consider fast-tracking this as it may fix up to 371 darwin packages according to CI results (and it is now conditioned such that it will not introduce any linux rebuilds).

Also since the number of rebuilds appears to be [moderate(?)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-causing-mass-rebuilds) would it be possible to target **master** instead? Friendly ping @K900 and @NickCao for comments and review!
