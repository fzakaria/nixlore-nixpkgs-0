From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.compiler-rt: fix eval of pkgsStatic on darwin
Date: Fri, 16 Oct 2026 06:01:19 +0000
Message-ID: <574706.c6209172781@nixpkgs.nixlore.dev>
In-Reply-To: <574706@nixpkgs.nixlore.dev>
References: <574706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574706#issuecomment-6209172781
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, it does.  While I don't really know whether omitting the input really makes sense on static darwin, let's fix the eval first, and interested parties can improve it later.
