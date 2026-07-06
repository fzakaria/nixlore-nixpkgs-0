From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.prometheus-fastapi-instrumentator: 7.1.0 -> 8.0.2
Date: Mon, 06 Jul 2026 15:26:56 +0000
Message-ID: <538898.c4894570386@nixpkgs.nixlore.dev>
In-Reply-To: <538898@nixpkgs.nixlore.dev>
References: <538898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538898#issuecomment-4894570386
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> Checking runtime dependencies for prometheus_fastapi_instrumentator-7.1.0-py3-none-any.whl
>   - starlette<1.0.0,>=0.30.0 not satisfied by version 1.1.0
> ```
>
> But this PR is for
>
> `prometheus_fastapi_instrumentator-8.0.2-py3-none-any.whl`

Oh good catch! The hash wasn't updated in the rebase. Now it is fixed.
