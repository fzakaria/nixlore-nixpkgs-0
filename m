From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] fastcdr: 2.3.0 -> 2.3.1
Date: Thu, 18 Sep 2025 06:41:22 +0000
Message-ID: <443864.c3305637929@nixpkgs.nixlore.dev>
In-Reply-To: <443864@nixpkgs.nixlore.dev>
References: <443864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443864#issuecomment-3305637929
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason we have the timeout so low?

Yes - precisely to catch these things. Eval will never take that long, so it did exactly what it was supposed to :)
