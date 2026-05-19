From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.clickhouse-cityhash: relax cython upper bound
Date: Tue, 19 May 2026 22:29:12 +0000
Message-ID: <521866.r4323710941@nixpkgs.nixlore.dev>
In-Reply-To: <521866@nixpkgs.nixlore.dev>
References: <521866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521866#pullrequestreview-4323710941
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that all of `python3{13,14}Packages.clickhouse-{cityhash,driver}` build on `x86_64-linux`
- Completely optional, but I noticed that `meta.license` is incorrect (should be `mit` FWICT, see the [license text](https://github.com/xzkostyan/clickhouse-cityhash/blob/1.0.2.5/LICENSE) and [PyPI](https://pypi.org/project/clickhouse-cityhash/)). Mind fixing this as well?

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
