From: "berquist" <berquist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy-groupies: 0.11.3 -> 0.12.3
Date: Fri, 25 Sep 2026 16:31:47 +0000
Message-ID: <566896.r5320115416@nixpkgs.nixlore.dev>
In-Reply-To: <566896@nixpkgs.nixlore.dev>
References: <566896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566896#pullrequestreview-5320115416
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

loompy (and any other package that would depend on groupies) fails because numba now tries to use a disk cache in `HOME` that isn't writable via the sandbox.  I have a separate patch that fixes this.

The previous version of groupies fails to pass tests at all on latest nixpkgs, so this is an improvement.

Reviewed-by: berquist <berquist@users.noreply.github.com>
