From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.prometheus-fastapi-instrumentator: 7.1.0 -> 8.0.2
Date: Mon, 06 Jul 2026 14:07:29 +0000
Message-ID: <538898.c4893740709@nixpkgs.nixlore.dev>
In-Reply-To: <538898@nixpkgs.nixlore.dev>
References: <538898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538898#issuecomment-4893740709
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW I don't understand how did nixpkgs-review passed - 96f63700bc85 seems to break it:
```
Checking runtime dependencies for prometheus_fastapi_instrumentator-7.1.0-py3-none-any.whl
  - starlette<1.0.0,>=0.30.0 not satisfied by version 1.1.0
```
Was there a `relaxDeps` setting before I rebased things?
