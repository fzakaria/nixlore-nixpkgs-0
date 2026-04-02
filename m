From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation missing on when to add a warning to aliases
Date: Thu, 02 Apr 2026 19:35:31 +0000
Message-ID: <493853.c4180056087@nixpkgs.nixlore.dev>
In-Reply-To: <493853@nixpkgs.nixlore.dev>
References: <493853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493853#issuecomment-4180056087
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bjornfor your suggestion of backporting renames to stable is not compatible with the current contribution guidelines

Where? Do you mean that aliases should have been listed as one of the examples of allowed changes to backport? My takaway from that paragraph:

1. It's OK to backport non-breaking changes; adding a package alias is non-breaking.
2. The list of examples is just that, examples; I don't think it needs to list _all_ types of non-breaking changes.

BTW, why the need to deprecate package names so quickly? The problem is non-existent if the deprecation period can span a whole release cycle. And even if we have a backporting process so you can deprecate more quickly, have you never had to bisect stuff in NixOS / your config? It's frustrating when NixOS impose needlessly strict version constraints on your config...
