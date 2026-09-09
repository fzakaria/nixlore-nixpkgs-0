From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rancher CLI skips TLS verification on Rancher CLI login command
Date: Wed, 09 Sep 2026 00:17:50 +0000
Message-ID: <494746.c5593777012@nixpkgs.nixlore.dev>
In-Reply-To: <494746@nixpkgs.nixlore.dev>
References: <494746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494746#issuecomment-5593777012
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is fixed in `rancher` 2.10.11 / 2.11.10 / 2.12.6 / 2.13.2 (per branch) and the latest bumps are to 2.15.1 by fdf793a51b1f on master and 2.14.2 by eefd7ae567dc on release-26.05, both in the channels now, so closing this (also this was filed against nixos-25.11 which is EOL now). reopen if i've missed something
