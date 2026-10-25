From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpsl: 0.21.5 -> 0.23.3
Date: Sun, 25 Oct 2026 22:19:57 +0000
Message-ID: <560230.r5645639095@nixpkgs.nixlore.dev>
In-Reply-To: <560230@nixpkgs.nixlore.dev>
References: <560230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560230#pullrequestreview-5645639095
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that `libpsl` and `libpsl-with-scripts` build on `x86_64-linux`, `aarch64-linux`, and `aarch64-darwin`
- Verified that `{pkgsStatic,pkgsCross.aarch64-multiplatform}.libpsl` build on `x86_64-linux`
- Verified that the revdeps `curl` and `libsoup_3` build on `x86_64-linux`
- Verified basic functionality of the `psl` and `psl-make-dafsa` binaries on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
