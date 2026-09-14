From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nautilus-python: 4.1.0 -> 4.2.0
Date: Mon, 14 Sep 2026 16:14:58 +0000
Message-ID: <563131.c5667059166@nixpkgs.nixlore.dev>
In-Reply-To: <563131@nixpkgs.nixlore.dev>
References: <563131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563131#issuecomment-5667059166
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you fetch the patch via `fetchpatch`?

Patches from unmerged PRs should not be fetched but vendored. Once upstream merges the PR, the patch should be fetched. See also [`pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/0191e42a36e20dce3eb7cc1ee0b760bb1897d916/pkgs/README.md#fetching-patches).

This is something @jtojnar should ideally take a look at, since they're also a maintainer upstream.
