From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.image: 2.18.1 -> 2.18.2
Date: Mon, 23 Feb 2026 14:01:01 +0000
Message-ID: <491992.c3944950414@nixpkgs.nixlore.dev>
In-Reply-To: <491992@nixpkgs.nixlore.dev>
References: <491992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491992#issuecomment-3944950414
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All failures are because the test environment lacks OpenGL. Example from `fntests.log` below:

We should figure out how to skip these tests, or add mesa (llvmpipe) to the test environment.
