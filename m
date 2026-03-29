From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: add mysql-config dependency
Date: Sun, 29 Mar 2026 07:45:15 +0000
Message-ID: <498421.c4149642683@nixpkgs.nixlore.dev>
In-Reply-To: <498421@nixpkgs.nixlore.dev>
References: <498421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498421#issuecomment-4149642683
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the `dovecot` package was recently refactored so that the derivation now takes the version as an argument, allowing for both versions 2.3 and 2.4 to coexist in `nixpkgs`, I have gated the change made in this PR to versions older than version 2.4.

This is because the upstream implementation was rewritten upstream to not use `mysql_config` - see https://github.com/dovecot/core/commit/2bd3247.
