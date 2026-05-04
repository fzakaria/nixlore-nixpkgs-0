From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/lint-commits: confirm Git names/emails are present
Date: Mon, 04 May 2026 16:42:30 +0000
Message-ID: <516199.c4372764876@nixpkgs.nixlore.dev>
In-Reply-To: <516199@nixpkgs.nixlore.dev>
References: <516199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516199#issuecomment-4372764876
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Historically, maintainer entries have been validated using the module system.

I won't grab links now from my phone, but there's a CI feature somewhere that evaluates the maintainer list as a list of `maintainer-module` submodules, surfacing any type errors (etc).

One advantage of keeping requirements, etc, as part of the module definition is that one day we may also use the module for more than just CI, e.g. for the `meta.maintainers` NixOS option.
