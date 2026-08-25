From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Change networking.firewall.checkReversePath to "loose"
Date: Tue, 25 Aug 2026 18:42:03 +0000
Message-ID: <550306.c5415056642@nixpkgs.nixlore.dev>
In-Reply-To: <550306@nixpkgs.nixlore.dev>
References: <550306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550306#issuecomment-5415056642
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It seems to break `nix-build -A nixosTests.firewall-nftables`.
> 
> To be honest I think this is a false-positive. I get the same error output on staging-nixos. To reproduce:

You're right. But I'm not comfortable with merging when a test is broken, sorry.
