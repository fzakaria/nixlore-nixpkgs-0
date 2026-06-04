From: "OrionOth" <OrionOth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec-firewall-bouncer: no longer autoregisters with lapi after 26.05 upgrade
Date: Thu, 04 Jun 2026 10:34:13 +0000
Message-ID: <526506.c4621330578@nixpkgs.nixlore.dev>
In-Reply-To: <526506@nixpkgs.nixlore.dev>
References: <526506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526506#issuecomment-4621330578
X-GitHub-Login: OrionOth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, trying to run `cscli bouncers list` fails with `Error: while setting up trace directory: mkdir /var/lib/crowdsec: file exists`. So this might be a slightly further back issue? Perhaps it is fixed with #446307? I haven't tested it yet, though I have been meaning to.
