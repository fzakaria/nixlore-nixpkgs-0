From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers/scripts/haskell/exclude.nu: init
Date: Tue, 09 Sep 2025 07:28:44 +0000
Message-ID: <441204.c3269298537@nixpkgs.nixlore.dev>
In-Reply-To: <441204@nixpkgs.nixlore.dev>
References: <441204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441204#issuecomment-3269298537
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we are too aggressive with letting them rip out packages that might be annoying. Otoh we should totally try and see how much of a problem it actually is.

Yeah, in general I think we should actually try to be too aggressive in the beginning. Only that will give us some data on cases where we were too aggressive, giving us an idea how far we can go. If we're being too conservative initially, we might just leave a lot of packages that could be removed in tree and won't really notice that more could be done.
