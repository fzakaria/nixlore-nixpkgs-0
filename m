From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lore, nixos/loreserver, nixosTests.loreserver: init at 0.8.4
Date: Sat, 27 Jun 2026 15:48:18 +0000
Message-ID: <532842.c4818921428@nixpkgs.nixlore.dev>
In-Reply-To: <532842@nixpkgs.nixlore.dev>
References: <532842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532842#issuecomment-4818921428
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm updating the PR, waiting for tests to pass and will run against nixpkgs-hammering again, then I can push and respond to/resolve some comments.

Really I could go either way on splitting lore/loreserver. On one hand it would save some disk space and bandwidth, but on the other hand the only thing that's better than having options is not needing them. Of course, if we _were_ going to have a split like this, it would be better to have it now rather than later.

At the moment I haven't split it.
