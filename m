From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark failing packages as broken
Date: Tue, 21 Oct 2025 19:20:38 +0000
Message-ID: <451447.c3429062122@nixpkgs.nixlore.dev>
In-Reply-To: <451447@nixpkgs.nixlore.dev>
References: <451447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451447#issuecomment-3429062122
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> trilinos is 4 major behind!

xyce can unpin trilions accroding to spack https://github.com/spack/spack-packages/blob/5ce2e954ef85769b410ce2550bac78382d75be27/repos/spack_repo/builtin/packages/xyce/package.py#L106

i will give it a try to upgrade trilinos since some of my packages (e.g. petsc) may optional rely on trilinos.
