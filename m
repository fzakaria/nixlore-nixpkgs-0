From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/{k3s,rke2}: merge & cleanup
Date: Sat, 13 Dec 2025 16:29:23 +0000
Message-ID: <469788.c3649588427@nixpkgs.nixlore.dev>
In-Reply-To: <469788@nixpkgs.nixlore.dev>
References: <469788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469788#issuecomment-3649588427
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I removed the `ci` and backport labels (and hope the bot doesn't add them again). Not sure if the backport label was intentional or a bot leftover, but I'd argue that we don't backport this PR, except there are good reasons to do so

I think we should still backport this at least to 25.11, so stable RKE2 updates can get tested more thoroughly. Your call though.
