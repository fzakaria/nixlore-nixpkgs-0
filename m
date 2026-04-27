From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.aiohttp
Date: Mon, 27 Apr 2026 13:44:42 +0000
Message-ID: <512389.c4327467582@nixpkgs.nixlore.dev>
In-Reply-To: <512389@nixpkgs.nixlore.dev>
References: <512389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512389#issuecomment-4327467582
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by https://github.com/python/cpython/pull/146024.
The failing tests will be fixed in aiohttp by https://github.com/aio-libs/aiohttp/pull/12395.
