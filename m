From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clblas: fix build with cmake4, fix build on darwin
Date: Wed, 05 Nov 2025 10:05:40 +0000
Message-ID: <458760.c3490303648@nixpkgs.nixlore.dev>
In-Reply-To: <458760@nixpkgs.nixlore.dev>
References: <458760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458760#issuecomment-3490303648
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`clmagma` uses `mkl` that is unfree and is unrelated to this PR. `clblas` looks fine now, no build errors.
