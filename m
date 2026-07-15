From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/services: fix reload/readiness bugs and add compliance coverage
Date: Wed, 15 Jul 2026 14:33:27 +0000
Message-ID: <540857.c4981775690@nixpkgs.nixlore.dev>
In-Reply-To: <540857@nixpkgs.nixlore.dev>
References: <540857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540857#issuecomment-4981775690
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the test is good yeah (`nix-build -A nixosTests.system-services-compliance`). looks like rebase on master here dropped the ghostunnel bits, so that leaves the PR cleaner now as well.
