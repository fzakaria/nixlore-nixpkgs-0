From: "namebee" <namebee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fop: 2.8 -> 2.11
Date: Wed, 08 Oct 2025 06:21:29 +0000
Message-ID: <449669.c3379845016@nixpkgs.nixlore.dev>
In-Reply-To: <449669@nixpkgs.nixlore.dev>
References: <449669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449669#issuecomment-3379845016
X-GitHub-Login: namebee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 16 packages failed to build:
>
> Are these packages already failing on the base branch, or are they breaking because of this PR?

I am unable to build them on the master branch as well, it doesn't seem to be due to this PR.

`explorerscript` is failing due to a missing dependency: `pybind11<2.14,>=2.13.6`.
`skytemple-ssb-debugger` is failing due to being dependent on `explorerscript`.

`skytemple-dtef` and `skytemple-files` are failing due to the `armips` package failing to build: `Compatibility with CMake < 3.5 has been removed from CMake.`
