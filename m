From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.osmpythontools: disable under Python 3.14
Date: Fri, 09 Jan 2026 00:54:12 +0000
Message-ID: <478229.c3726597926@nixpkgs.nixlore.dev>
In-Reply-To: <478229@nixpkgs.nixlore.dev>
References: <478229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478229#issuecomment-3726597926
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, only Python 3.7 - 3.13 are supported at this time.

As far as I can see, this error occurs already when attempting to build dependency `geojson` for Python 3.14. So I guess it'd be more appropriate to disable Python ≥ 3.14 there, rather than for `osmpythontools` (which for all we know might even build and work fine in that Python version without any own code changes once all of its dependencies are compatible to Python 3.14).
