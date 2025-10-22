From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.click: 8.1.8 -> 8.2.1
Date: Wed, 22 Oct 2025 03:56:08 +0000
Message-ID: <448189.c3430400747@nixpkgs.nixlore.dev>
In-Reply-To: <448189@nixpkgs.nixlore.dev>
References: <448189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448189#issuecomment-3430400747
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `todoman` also encounters the error from `test_sane_config` when starting the resulting executable with no arguments/subcommand (with my config at least). I don't have the time to fix this right now though, sorry.
> 
> In that case let's stick with version 8.2.1 for now.

8.3.1 should fix that issue: https://github.com/NixOS/nixpkgs/pull/454434
