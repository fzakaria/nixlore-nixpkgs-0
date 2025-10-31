From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: avoid passing args around
Date: Fri, 31 Oct 2025 22:38:14 +0000
Message-ID: <457329.c3475089813@nixpkgs.nixlore.dev>
In-Reply-To: <457329@nixpkgs.nixlore.dev>
References: <457329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457329#issuecomment-3475089813
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A lot of usage (e.g. in workflows) is logically separating "args for `ci/default.nix`" from "args for the specific attribute" by putting the former before `-A` and the latter after `-A`.

Interesting, I have never looked at it like this. :bulb:

> However, I wonder if it still makes sense to update the usages anyway, so that someone reading them can tell these args are for the file instead of the attribute?

Not sure, because there is no "the file". The arguments are spread across multiple files. Some of these files are only relevant, *because* a certain attribute is selected.
