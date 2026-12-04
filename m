From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openrc: init at 0.64.0; nixos/modular-services: make backend switchable; nixos/modular-services: add OpenRC consumer; nixos/tests: added openrc
Date: Fri, 04 Dec 2026 16:56:27 +0000
Message-ID: <597017.c7418188601@nixpkgs.nixlore.dev>
In-Reply-To: <597017@nixpkgs.nixlore.dev>
References: <597017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597017#issuecomment-7418188601
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm feeling uncomfortable with the approach here giving `lib.services` exhaustive notion of some centralized top-down `backend` enum (here: systemd, openrc).

i have suggested a decentralized approach at #540863. that makes sure the generic (non-NixOS) side has no notion of where it is used, instead just offering info, that then any consumers (NixOS, others) can use as they see fit, be it from outside nixpkgs.

given your interest in modular services, consider joining our matrix channel, where we organize bi-weekly meetings as well.
