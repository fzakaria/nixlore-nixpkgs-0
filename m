From: "mirdukkkkk" <mirdukkkkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.graphql-core: 3.2.7 -> 3.2.13
Date: Sat, 07 Nov 2026 13:59:38 +0000
Message-ID: <582423.c6707873404@nixpkgs.nixlore.dev>
In-Reply-To: <582423@nixpkgs.nixlore.dev>
References: <582423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582423#issuecomment-6707873404
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This fails for me currently
>
> ```
> substituteStream() in derivation python3.14-graphql-core-3.2.13: ERROR: pattern \,\ \"setuptools\>=59\,\<81\" doesn't match anything in file 'pyproject.toml'
> ```
Updated the setuptools pattern to <85 to match upstream 3.2.13, builds fine now.
