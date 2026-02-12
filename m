From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: expose option for LDAP support
Date: Thu, 12 Feb 2026 10:58:57 +0000
Message-ID: <482356.c3890184307@nixpkgs.nixlore.dev>
In-Reply-To: <482356@nixpkgs.nixlore.dev>
References: <482356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482356#issuecomment-3890184307
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR!

Changes look good and I can build this fine locally if I cherry-pick the changes on top of master.

Could you rebase onto the latest master so that we see the tests passing in hydra as well, please?
(They're currently failing because 1.4.9.1 had some weird version strings that our tests don't like.)
