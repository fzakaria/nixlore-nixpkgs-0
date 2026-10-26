From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsyslog: 8.2608.0 -> 8.2610.0
Date: Mon, 26 Oct 2026 18:03:34 +0000
Message-ID: <578798.c6423608377@nixpkgs.nixlore.dev>
In-Reply-To: <578798@nixpkgs.nixlore.dev>
References: <578798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578798#issuecomment-6423608377
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Addresses GHSA-xmp9-244p-5ggv

Is this acccurate?

The GHSA advisory has no mention of fixes or fixed version (but that wouldn't be the first time a GHSA does not).

The CVE information states:

> ```
> Affected >= 1.15.0, <= 8.2610.0
>                      ^
> ```
So `8.2610.0` *is* affected according to both most authoritative sources for the advisory.

The advisory also states:

> No version is currently listed as fully patched. A fixed release will be recorded here when the containment work is released.

And finally, in the advisory:

> To still provide better security against malicious data, the patch implements a filesystem sandbox [...]

I guess a sandbox would be important enough to mention in the Changelog, and none of that in the Changelog. From a very superficial look, the changes also don't appear to implement one, at least by name. (Other than in some AI workflow harness...)
