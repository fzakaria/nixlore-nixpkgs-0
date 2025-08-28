From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: add a shebang to the stats comparison script
Date: Thu, 28 Aug 2025 14:19:44 +0000
Message-ID: <437697.c3233698670@nixpkgs.nixlore.dev>
In-Reply-To: <437697@nixpkgs.nixlore.dev>
References: <437697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437697#issuecomment-3233698670
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I ran running it directly because I found the `combinedDir` parameter irritating to satisfy.

OK, I see the problem. You essentially have two "no-op" combined directories, because each `full` creates one. The current `full` thing is not really useful, I think.

I think we can make that better... I'll work something out.
