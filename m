From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lima: 2.1.4 (aarch64-darwin) Fails to Build on Tahoe 26.2
Date: Sun, 12 Jul 2026 12:05:44 +0000
Message-ID: <540426.c4951109527@nixpkgs.nixlore.dev>
In-Reply-To: <540426@nixpkgs.nixlore.dev>
References: <540426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540426#issuecomment-4951109527
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [#536365](https://github.com/NixOS/nixpkgs/pull/536365) may be the general fix and needs validation.

Yup this is indeed the case, it's been addressed with temp fixes in a few other packages like starship as you referenced. I've opened a PR #541023 replicating the fix used by vfkit (#539768) since it's most similar to lima's setup (not that it really matters that much)
