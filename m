From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: remove remaining `meta = with .*lib;`
Date: Sun, 14 Dec 2025 20:39:25 +0000
Message-ID: <470830.c3652031538@nixpkgs.nixlore.dev>
In-Reply-To: <470830@nixpkgs.nixlore.dev>
References: <470830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470830#issuecomment-3652031538
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Went ahead and tackled remaining `with meta = .*lib;` (`meta = with lib.maintainers;` should be ok). The output of the meta checker on the comprehensive (latest) state of the PR is the same so I won't post it again here.
