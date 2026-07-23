From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: fix read past NUL
Date: Thu, 23 Jul 2026 17:52:25 +0000
Message-ID: <541663.rc3640236218@nixpkgs.nixlore.dev>
In-Reply-To: <541663.rc3639190840@nixpkgs.nixlore.dev>
References: <541663@nixpkgs.nixlore.dev> <541663.rc3639190840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541663#discussion_r3640236218
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/make-binary-wrapper/combination/combination.c b/pkgs/test/make-binary-wrapper/combination/combination.c

OK, I see some discussion in the [original PR](https://github.com/NixOS/nixpkgs/pull/124556) about golden tests. IMO these are rather pointless and we should test the behaviour of the wrapped binaries rather than their literal source code, but maybe this is out of scope for this PR.
