From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spire: 1.13.1 -> 1.13.2
Date: Wed, 22 Oct 2025 15:14:59 +0000
Message-ID: <454565.c3432949842@nixpkgs.nixlore.dev>
In-Reply-To: <454565@nixpkgs.nixlore.dev>
References: <454565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454565#issuecomment-3432949842
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR you link is related to updating to 1.25.2. AFAICT the tests break because of a regression in that version.

https://github.com/NixOS/nixpkgs/pull/449539#issuecomment-3419576504

I'm running a review but I dont think the package will build and tests will pass until go 1.25.3 lands
