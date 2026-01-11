From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlTestHook: explicitly set encoding to UTF8
Date: Sun, 11 Jan 2026 16:32:24 +0000
Message-ID: <479043.c3734967727@nixpkgs.nixlore.dev>
In-Reply-To: <479043@nixpkgs.nixlore.dev>
References: <479043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479043#issuecomment-3734967727
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A bit in doubt whether this should go to staging or not. It's under 1000 rebuilds but it is over 500, so a bit in between what the guidelines suggest.

It's actually 494 rebuilds according to CI. nixpkgs-review just shows all the `.dist` packages as rebuilds as well, I don't quite understand that part. I don't think they count, actually.

That being said... why are failing so many of them? Is this expected / are they failing on master, too?
