From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] rmfakecloud: 0.0.24 -> 0.0.25
Date: Wed, 13 Aug 2025 12:23:05 +0000
Message-ID: <433368.c3183669850@nixpkgs.nixlore.dev>
In-Reply-To: <433368@nixpkgs.nixlore.dev>
References: <433368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433368#issuecomment-3183669850
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I always forget the syntax, let's try this (not sure why passthru test was skipped):
@ofborg eval nixosTests.rmfakecloud
