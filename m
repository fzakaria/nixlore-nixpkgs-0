From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.python: per arch derivation
Date: Wed, 20 Aug 2025 11:45:10 +0000
Message-ID: <434672.c3205879680@nixpkgs.nixlore.dev>
In-Reply-To: <434672@nixpkgs.nixlore.dev>
References: <434672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434672#issuecomment-3205879680
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@frontear

the `debugpy` extensions contains binaries only in the fully vendored pydevd and it seems that regardless of platform it delivers everything, dylib, so, exes...  with a notable exception of aarch64. So to me it doesn't seem that package needs per arch derivations.

I never used it so if it doesn't work there may be a different reason.
