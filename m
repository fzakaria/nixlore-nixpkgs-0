From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openrc: init at 0.64.0; nixos/modular-services: make backend switchable; nixos/modular-services: add OpenRC consumer; nixos/tests: added openrc
Date: Fri, 04 Dec 2026 17:02:00 +0000
Message-ID: <597017.c7418325509@nixpkgs.nixlore.dev>
In-Reply-To: <597017@nixpkgs.nixlore.dev>
References: <597017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597017#issuecomment-7418325509
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i'm feeling uncomfortable with the approach here giving `lib.services` exhaustive notion of some centralized top-down `backend` enum (here: systemd, openrc).
> 
> i have suggested a decentralized approach at #540863. that makes sure the generic (non-NixOS) side has no notion of where it is used, instead just offering info, that then any consumers (NixOS, others) can use as they see fit, be it from outside nixpkgs.

Good point. I wasn’t happy with that either – it was more of an ad hoc solution. I’ll try basing my pull request on yours to see if it works with your solution.
