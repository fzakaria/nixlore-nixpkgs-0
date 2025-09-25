From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] ghidra-extensions.findcrypt: 3.0.5 -> 3.1.2
Date: Thu, 25 Sep 2025 10:24:36 +0000
Message-ID: <442699.r3266947146@nixpkgs.nixlore.dev>
In-Reply-To: <442699@nixpkgs.nixlore.dev>
References: <442699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442699#pullrequestreview-3266947146
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

>  finalAttrs is not supported on stable for Ghidra.

That's not a reason for not cherry-picking. That just means the backport will have to resolve conflicts - and it is much easier to check the resolution of conflicts with the diff provided when the footer is not set.
