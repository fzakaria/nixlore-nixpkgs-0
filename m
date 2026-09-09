From: "colinxu2020" <colinxu2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mypy: 2.1.0 -> 2.3.1
Date: Wed, 09 Sep 2026 05:54:43 +0000
Message-ID: <560110.c5596528844@nixpkgs.nixlore.dev>
In-Reply-To: <560110@nixpkgs.nixlore.dev>
References: <560110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560110#issuecomment-5596528844
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might be necessary to also add `ast-serialize` to `dependencies`, and not only in `build-system`.
>
> Mypy lists `"ast-serialize>=0.6.0,<1.0.0"` under its project dependencies in its [pyproject.toml](https://github.com/python/mypy/blob/v2.3.1/pyproject.toml), making it a runtime dependency.
>
> I ran into this while trying to package something that depends on mypy. Also seems to be an issue with mypy 2.1.0.

Thanks, Resolved in 46f45fd :)
