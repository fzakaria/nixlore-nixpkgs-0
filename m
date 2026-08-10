From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.click: 8.3.3 -> 8.4.2
Date: Mon, 10 Aug 2026 17:36:09 +0000
Message-ID: <544890.c5243752903@nixpkgs.nixlore.dev>
In-Reply-To: <544890@nixpkgs.nixlore.dev>
References: <544890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544890#issuecomment-5243752903
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some reverse dependencies in `passthru.tests` are failing

Updating typer will fix at least that one because it started vendoring click in 0.26.0.
But the last attempt to update it failed: 1719162d8237130b00a67cca1020fd11614f24a7
cc @mweinelt
