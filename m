From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages.chickenEggs.glut: fix eval on darwin
Date: Wed, 10 Sep 2025 13:15:58 +0000
Message-ID: <440201.c3274941464@nixpkgs.nixlore.dev>
In-Reply-To: <440201@nixpkgs.nixlore.dev>
References: <440201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440201#issuecomment-3274941464
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No objections to reverting in principle, but we should somehow progress on nixpkgs-review's side, too.

The problem I see is that nixpkgs-review with local eval is also used for r-ryantm PRs. So if updates are blocked / produce only "failing to build" reviews, that's bad.
