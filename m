From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: fix site-start.el native compilation destination
Date: Tue, 07 Jul 2026 06:23:59 +0000
Message-ID: <538964.r4642290018@nixpkgs.nixlore.dev>
In-Reply-To: <538964@nixpkgs.nixlore.dev>
References: <538964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538964#pullrequestreview-4642290018
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> So starting Emacs with an empty .emacs.d will not create an *Async-native-compile-log* buffer and .emacs.d/ remains empty.

Tested changes locally, working ok now as described.

Good catch!

Reviewed-by: panchoh <panchoh@users.noreply.github.com>
