From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless-ngx: unpin all dependencies
Date: Mon, 08 Dec 2025 04:07:17 +0000
Message-ID: <468577.c3624587907@nixpkgs.nixlore.dev>
In-Reply-To: <468577@nixpkgs.nixlore.dev>
References: <468577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468577#issuecomment-3624587907
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also the PR you linked this to, gotenberg-client, is a good example why this is not a good idea: that is a library maintained by the upstream developer solely for paperless and he does not preserve backwards compatibility fully and usually it only makes sense to update it, when paperless requires it. Doing it early just creates work and has no point.

The paperless-ngx maintainers didn't react to https://github.com/NixOS/nixpkgs/pull/465222.
Either disable automatic updates or make sure such a PR doesn't sit around without comment for two weeks.

There was also https://github.com/NixOS/nixpkgs/pull/468482 which is certainly not specific to paperless-ngx. Thus celery should remain unpinned.
