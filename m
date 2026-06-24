From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] librewolf-bin-unwrapped: 152.0-1 -> 152.0.2-1
Date: Wed, 24 Jun 2026 22:11:36 +0000
Message-ID: <534931.c4794091506@nixpkgs.nixlore.dev>
In-Reply-To: <534931@nixpkgs.nixlore.dev>
References: <534931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534931#issuecomment-4794091506
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am a maintainer though? (L111) @NixOS/nixpkgs-ci is this a bug?

This PR shows as zero rebuilds, so it's possible CI sees that as "no affected packages", therefore "no relevant maintainers".

I vaguely recall us also having some "package files in by-name" inference, though, so it could be a bug.
