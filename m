From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Change networking.firewall.checkReversePath to "loose"
Date: Fri, 04 Sep 2026 10:22:58 +0000
Message-ID: <550306.c5539089995@nixpkgs.nixlore.dev>
In-Reply-To: <550306@nixpkgs.nixlore.dev>
References: <550306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550306#issuecomment-5539089995
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor would you mind taking a look at this PR again?

The fix for the failing nftables test now made it to master and the first [hydra run](https://hydra.nixos.org/eval/1828756?filter=firewall-nftables&compare=1828722&full=#tabs-now-succeed) shows no errors. So I think all tests should pass now.
Additionally I just rebased this again so we are up-to-date with staging-nixos. 

Thanks in advance. :)
