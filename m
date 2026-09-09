From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: joserfc PBES2 p2c Unbounded Iteration Count enables Denial of Service (DoS)
Date: Wed, 09 Sep 2026 00:19:05 +0000
Message-ID: <496658.c5593788603@nixpkgs.nixlore.dev>
In-Reply-To: <496658@nixpkgs.nixlore.dev>
References: <496658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496658#issuecomment-5593788603
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is fixed in `python3Packages.joserfc` 1.6.3 and the latest bump is to 1.6.9 by e6d972ec2918 on master and d90cfcccce4f on release-26.05, both in the channels now, so closing this (also this was filed against nixos-25.11 which is EOL now). reopen if i've missed something
