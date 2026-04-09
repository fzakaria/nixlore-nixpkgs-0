From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.codediff-nvim: fix library build on Darwin
Date: Thu, 09 Apr 2026 03:16:29 +0000
Message-ID: <508094.c4211201150@nixpkgs.nixlore.dev>
In-Reply-To: <508094@nixpkgs.nixlore.dev>
References: <508094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508094#issuecomment-4211201150
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> vimplugin-codediff.nvim> -- Found OpenMP_C: -fopenmp=libomp (found version "5.1")
> vimplugin-codediff.nvim> -- Found OpenMP_CXX: -fopenmp=libomp (found version "5.1")
> vimplugin-codediff.nvim> -- Found OpenMP: TRUE (found version "5.1")
> vimplugin-codediff.nvim> -- OpenMP found: Character-level diff will use multi-core parallelization

Build looks good, tested and works locally. Thanks :)
