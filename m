From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/haskell/hydra-report: speed up with --no-instantiate
Date: Tue, 02 Sep 2025 14:47:51 +0000
Message-ID: <439495.c3245672976@nixpkgs.nixlore.dev>
In-Reply-To: <439495@nixpkgs.nixlore.dev>
References: <439495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439495#issuecomment-3245672976
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GHA runner will give us 4 cores anyway, so might as well use them. We do for Eval as well, and it works well. More probably doesn't make sense.

On my machine:
- 1 worker: ~3 minutes
- 2 workers: 2:06
- 3 workers: 1:34
- 4 workers: 1:23

I went with 3.
