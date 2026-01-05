From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lsprotocol: split 2023/2025 and use 2023 by default
Date: Mon, 05 Jan 2026 23:04:16 +0000
Message-ID: <437306.c3712392879@nixpkgs.nixlore.dev>
In-Reply-To: <437306@nixpkgs.nixlore.dev>
References: <437306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437306#issuecomment-3712392879
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are currently several libraries simultaneously packaged at different versions or sources: `numpy_1`/`numpy_2`, `cython_0`/`cython`, `pydantic_1`/`pydantic`, `pygame-ce`/`pygame`...

Hopefully none of these overridden versions are used within `python3Packages`, i.e., in `pkgs/development/python-modules`.
