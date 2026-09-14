From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcap_ng: disable tests on static
Date: Mon, 14 Sep 2026 14:33:57 +0000
Message-ID: <562812.c5665657355@nixpkgs.nixlore.dev>
In-Reply-To: <562812@nixpkgs.nixlore.dev>
References: <562812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562812#issuecomment-5665657355
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.9.6 + upstream patches for static musl in https://github.com/NixOS/nixpkgs/pull/563204, this'll take a bit to hit channels. If we are lucky 0.9.7 releases before the next cycle. If not, we can pick the upstream-blessed patches instead of just disabling tests, which is nicer. I needed to do that update anyway, picking the patches doesn't cost anything.
