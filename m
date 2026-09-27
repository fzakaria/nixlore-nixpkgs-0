From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlBuildExtension, buildPgrxExtension: enable __structuredAttrs
Date: Sun, 27 Sep 2026 13:37:36 +0000
Message-ID: <566600.c5856342084@nixpkgs.nixlore.dev>
In-Reply-To: <566600@nixpkgs.nixlore.dev>
References: <566600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566600#issuecomment-5856342084
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, based on what?

I'd say currently it's entirely fine to merge 534 rebuilds (and fewer on darwin) - the hydra queue is essentially empty right now.

Many of these extensions are really fast to build, too.
