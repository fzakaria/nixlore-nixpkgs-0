From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scenefx: add default version alias that was forgot in #539969
Date: Wed, 12 Aug 2026 10:47:48 +0000
Message-ID: <551672.c5265687038@nixpkgs.nixlore.dev>
In-Reply-To: <551672@nixpkgs.nixlore.dev>
References: <551672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551672#issuecomment-5265687038
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

people are using packages from nixpkgs outside of nixpkgs

While i don't have an example of scenefx being used outside of nixpkgs, and it might be niche enough to not have been, we generally don't change the package set in backwards incompatible ways without informing the user with warnings or throws.

> change scenefx_0_5 back to scenefx

so it needs to be split again on the next update?
