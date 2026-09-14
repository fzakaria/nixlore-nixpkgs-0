From: "edgar-vincent" <edgar-vincent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplipWithPlugin: `AttributeError: module 'urllib.request' has no attribute 'URLopener'`
Date: Mon, 14 Sep 2026 17:32:34 +0000
Message-ID: <563273.c5668044851@nixpkgs.nixlore.dev>
In-Reply-To: <563273@nixpkgs.nixlore.dev>
References: <563273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563273#issuecomment-5668044851
X-GitHub-Login: edgar-vincent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since when am I the hplip maintainer?

Sorry, I know you aren't. It's just that there are no maintainers listed and you were the last person to update the package. I've removed your mention, you can ignore this.

> https://docs.python.org/3.13/library/urllib.request.html#urllib.request.URLopener was removed in Python 3.14. This has to be fixed in hplip or the package has to be pinned to python313.

Indeed. Debian and Ubuntu applied this patch: https://launchpadlibrarian.net/800485629/hplip-no-urlopener.patch but I don't know what the general policy is in NixOS.
