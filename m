From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins.dprint-plugin-json: 0.20.0 -> 0.21.0
Date: Mon, 20 Oct 2025 17:12:59 +0000
Message-ID: <453857.c3423017579@nixpkgs.nixlore.dev>
In-Reply-To: <453857@nixpkgs.nixlore.dev>
References: <453857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453857#issuecomment-3423017579
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, we don't have scope support for by-name, yet. That means everything in the `by-name/dprint` folder "belongs" to the maintainers of dprint.

We recently improved maintainer pings, so they do work on *all* files in a by-name folder - that's why you're starting to see this.

We are working on improving this, but it will take a while.
