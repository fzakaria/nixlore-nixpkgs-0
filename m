From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tree-sitter: 0.26.11 -> 0.27.1
Date: Sun, 18 Oct 2026 08:42:52 +0000
Message-ID: <572638.c6247760241@nixpkgs.nixlore.dev>
In-Reply-To: <572638@nixpkgs.nixlore.dev>
References: <572638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572638#issuecomment-6247760241
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kind of, yes. passthru.tests aren't built by default, the idea is simply that these are recommended tests to run when updating the package. We don't really have any automation that tells you if you broke one of those tests unfortunately. I personally like to add important direct dependencies to passthru.tests, makes testing mass rebuild PRs a tad easier.
