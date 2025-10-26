From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests.overriding: buildPythonPackage: test `stdenv` customisation via `buildPythonPackage.override`
Date: Sun, 26 Oct 2025 01:47:54 +0000
Message-ID: <455462.r3380382904@nixpkgs.nixlore.dev>
In-Reply-To: <455462@nixpkgs.nixlore.dev>
References: <455462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455462#pullrequestreview-3380382904
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for adding tests!

It'd be good if we also had tests covering the deprecated way of overriding `stdenv` (to avoid it breaking prematurely).

Now that you've added tests, are we ready to backport (minus release notes)?

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
