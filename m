From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: revert removal and update to latest version
Date: Fri, 10 Oct 2025 13:56:23 +0000
Message-ID: <444821.c3390293342@nixpkgs.nixlore.dev>
In-Reply-To: <444821@nixpkgs.nixlore.dev>
References: <444821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444821#issuecomment-3390293342
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah,  I just fixed a typo where a call to the new cli was not prefixed with `--extra-experimental-features` this package is ready to go.

Though if anyone wants to put themselves as co-maintainer I would really appreciate it. There are still some TODOs like removing the shaderc `overrideAttrs` which I will get around to doing when I eventually figure it out (or someone else does)
