From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] matrix-tuwunel: 1.4.8 -> 1.4.9.1
Date: Fri, 02 Jan 2026 12:04:48 +0000
Message-ID: <476200.c3705190514@nixpkgs.nixlore.dev>
In-Reply-To: <476200@nixpkgs.nixlore.dev>
References: <476200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476200#issuecomment-3705190514
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a security update.

The `testVersion` test is failing because [upstream didn't update the 1.4.8 version string to 1.4.9.1](https://github.com/matrix-construct/tuwunel/issues/250).

However, the package tests (which run the server) pass, all the functional passthru tests pass, and I backported this to my branch of 25.11, deployed to my server, and everything seems fine.

So, merging despite the version kerfuffle.
