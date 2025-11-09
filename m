From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_xandikos:_optionally_depend_on_python-systemd_t?= =?utf-8?q?o_support_socket_activ=E2=80=A6?=
Date: Sun, 09 Nov 2025 20:50:20 +0000
Message-ID: <429187.r3440360461@nixpkgs.nixlore.dev>
In-Reply-To: <429187@nixpkgs.nixlore.dev>
References: <429187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429187#pullrequestreview-3440360461
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to make it optional. The optional dependency aiohttp-openmetrics also isn't.
It would be a different story if this were in python3Packages.
