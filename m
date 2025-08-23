From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pypy3: why do we not include `python` and `python3` binaries?
Date: Sat, 23 Aug 2025 03:23:21 +0000
Message-ID: <435752.c3216191977@nixpkgs.nixlore.dev>
In-Reply-To: <435752@nixpkgs.nixlore.dev>
References: <435752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435752#issuecomment-3216191977
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The lack of these binaries forces any packages wishing to support PyPy to use `${python.interpreter}`

Packages should do that anyway and I always leave a review when I notice it not being done.
