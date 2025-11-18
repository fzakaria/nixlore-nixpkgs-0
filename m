From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jocalsend
Date: Tue, 18 Nov 2025 18:47:58 +0000
Message-ID: <462862.c3549092010@nixpkgs.nixlore.dev>
In-Reply-To: <462862@nixpkgs.nixlore.dev>
References: <462862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462862#issuecomment-3549092010
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general I merge backports of `init` PRs more aggressively than updates, because they *can't break existing use-cases on the stable branch*.

There was an approval already, but if it fails at that time already, then apparently nobody actually tried to build it. No harm done - just fixing the build will be enough.
