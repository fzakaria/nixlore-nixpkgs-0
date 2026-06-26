From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot.tmp: also clean /var/tmp on boot when cleanOnBoot is set
Date: Fri, 26 Jun 2026 22:16:37 +0000
Message-ID: <523600.c4813793345@nixpkgs.nixlore.dev>
In-Reply-To: <523600@nixpkgs.nixlore.dev>
References: <523600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523600#issuecomment-4813793345
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you say in the description, we already add a rule with `D!`, and it overrides the upstream rule, hence the warning in the logs to point that out.

So I don't believe that this changes anything besides eliminating that one warning in the logs.
