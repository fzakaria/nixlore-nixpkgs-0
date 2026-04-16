From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Thu, 16 Apr 2026 16:35:33 +0000
Message-ID: <446307.c4261756504@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4261756504
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, this approach could be interesting for making sure the user defined directories are respected, instead of just setting up in /etc despite giving the option not to. Another way of solving this, similar to how you did with environment.etc could be creating all files and directories in a derivation with pkgs.runCommand and just executing a single cp on crowdsec-setup.

Yeah, that could be done in a follow up (and especially smaller PR) :+1:
