From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.llvm.llvm (staging-next)
Date: Mon, 28 Sep 2026 10:23:11 +0000
Message-ID: <565696.c5868051378@nixpkgs.nixlore.dev>
In-Reply-To: <565696@nixpkgs.nixlore.dev>
References: <565696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565696#issuecomment-5868051378
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm aware of both. Torch has broken in multiple ways both on master and on staging since the initial report.
- https://github.com/NixOS/nixpkgs/issues/560210. 

`migraphx` is new but higher in the tree of dependencies than torch.

Current goal is to get torch stable on staging, then master, then look at migraphx. (other's are free to beat me to migraphx)
