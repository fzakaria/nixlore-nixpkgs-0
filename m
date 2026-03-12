From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/forgejo.runner: initialize module
Date: Thu, 12 Mar 2026 13:37:09 +0000
Message-ID: <496325.c4046839369@nixpkgs.nixlore.dev>
In-Reply-To: <496325@nixpkgs.nixlore.dev>
References: <496325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496325#issuecomment-4046839369
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, we may want to rethink this structure slightly. Runner 12.7.0 added multiple server connections [forgejo.org/2026-02-monthly-report#forgejo-runner-v1270](https://forgejo.org/2026-02-monthly-report/#forgejo-runner-v1270)

Yes! This is something I wanted to point out ever since we merged #492254. Unfortunately, I had no time to review this PR here yet. But there are a lot of things we can and should absolutely leverage and do differently.

I am hoping I have some time for this within the next two weeks.
