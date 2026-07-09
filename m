From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: refactor tempdir context manager in test_tmpdir.py
Date: Thu, 09 Jul 2026 15:24:20 +0000
Message-ID: <540017.r4664282357@nixpkgs.nixlore.dev>
In-Reply-To: <540017@nixpkgs.nixlore.dev>
References: <540017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540017#pullrequestreview-4664282357
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is probably better. We don't really care about the precise semantics of how Python picks a temp dir, we just care what it is.

Reviewed-by: jfly <jfly@users.noreply.github.com>
