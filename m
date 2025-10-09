From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] onetbb: Fix hwloc-related tests on !isx86
Date: Thu, 09 Oct 2025 00:56:31 +0000
Message-ID: <450089.c3383684131@nixpkgs.nixlore.dev>
In-Reply-To: <450089@nixpkgs.nixlore.dev>
References: <450089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450089#issuecomment-3383684131
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest adding a setup-hook in hwloc that
```
export HWLOC_XMLFILE="@topology@"
```
like mpi-check-hook does.

~~Look's like onetbb use the vendored hwloc.~~
