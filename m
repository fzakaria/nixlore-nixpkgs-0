From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hash_extender: fix `gcc-15` build
Date: Mon, 23 Feb 2026 10:32:24 +0000
Message-ID: <493001.c3943923673@nixpkgs.nixlore.dev>
In-Reply-To: <493001@nixpkgs.nixlore.dev>
References: <493001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493001#issuecomment-3943923673
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks a lot. But wouldn't it be easier to just bump the `src` to the current `master`? But nevertheless, feel free to merge.

I tried it initially, but `master` crashed on fortified source exposing the overflows: https://github.com/iagox86/hash_extender/issues/26 . Thus just the minimal backport.
