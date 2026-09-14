From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplipWithPlugin: `AttributeError: module 'urllib.request' has no attribute 'URLopener'`
Date: Mon, 14 Sep 2026 17:14:38 +0000
Message-ID: <563273.c5667825494@nixpkgs.nixlore.dev>
In-Reply-To: <563273@nixpkgs.nixlore.dev>
References: <563273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563273#issuecomment-5667825494
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.python.org/3.13/library/urllib.request.html#urllib.request.URLopener was removed in Python 3.14. This has to be fixed in hplip or the package has to be pinned to python313.
