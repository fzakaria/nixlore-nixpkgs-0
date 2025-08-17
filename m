From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pypy: make CFFI builds find libsqlite3
Date: Sun, 17 Aug 2025 15:20:51 +0000
Message-ID: <431707.c3194453485@nixpkgs.nixlore.dev>
In-Reply-To: <431707@nixpkgs.nixlore.dev>
References: <431707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431707#issuecomment-3194453485
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strictly speaking the expectation of DT_SONAME in general is also an ongoing concern for CPython3 `ctypes.util` in general,  although they seem to avoid the question as much as possible https://github.com/python/cpython/issues/65821 https://github.com/python/cpython/pull/18380
