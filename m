From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.virtualenv: make seeded pip prefer the system CA bundle
Date: Wed, 28 Oct 2026 16:46:29 +0000
Message-ID: <576573.c6475029502@nixpkgs.nixlore.dev>
In-Reply-To: <576573@nixpkgs.nixlore.dev>
References: <576573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576573#issuecomment-6475029502
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note: virtualenv on staging already fails to build without this change (`filelock<4,>=3.24.2 not satisfied by version 4.1.2`); with `pythonRelaxDeps = [ "filelock" ]` it builds and the tests pass. That needs a separate fix.

fixed by https://github.com/NixOS/nixpkgs/pull/577206
