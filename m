From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert: openssl: use --cross-compile-prefix to skip strerror tests
Date: Thu, 20 Nov 2025 00:25:49 +0000
Message-ID: <463254.c3555194687@nixpkgs.nixlore.dev>
In-Reply-To: <463254@nixpkgs.nixlore.dev>
References: <463254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463254#issuecomment-3555194687
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is `--cross-compile-prefix` not `stdenv.cc.targetPrefix` here, anyway?

https://github.com/openssl/openssl/blob/6b4ad7f8d8f40564621495f0f6183f9e7639d768/INSTALL.md#cross-compile-prefix
