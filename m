From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycontrol4: remove async_timeout dependency
Date: Thu, 13 Nov 2025 03:25:37 +0000
Message-ID: <461126.c3525067570@nixpkgs.nixlore.dev>
In-Reply-To: <461126@nixpkgs.nixlore.dev>
References: <461126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461126#issuecomment-3525067570
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> my primary point was about vendoring over fetching

The documentation says

> When adding patches in this manner you should be reasonably sure that the used URL is stable.

but these inactive projects are unlikely to ever react to or merge the pull request. I doubt commit will disappear.
Also, you can simply push the commit to another branch in your fork to keep it available.

EDIT: I noticed pycontrol isn't actually inactive but the others I'm making PRs for are.
