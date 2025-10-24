From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.backports-zstd: fix hash
Date: Fri, 24 Oct 2025 11:38:46 +0000
Message-ID: <455143.c3442684510@nixpkgs.nixlore.dev>
In-Reply-To: <455143@nixpkgs.nixlore.dev>
References: <455143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455143#issuecomment-3442684510
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fetchSubmodules = true? maybe without?

That file `src/c/zstd/build/VS2008/fullbench/fullbench.vcproj` is from a submodule.
