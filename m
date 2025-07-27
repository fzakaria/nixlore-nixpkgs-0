From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mandelbrot-cli: init at 0-unstable-2025-07-16
Date: Sun, 27 Jul 2025 21:13:52 +0000
Message-ID: <428756.r3059686406@nixpkgs.nixlore.dev>
In-Reply-To: <428756@nixpkgs.nixlore.dev>
References: <428756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428756#pullrequestreview-3059686406
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hello,

Thanks for the PR.

As you may have noticed, there's no test being triggered by the CI. The reason is that the commit message and the PR title are wrong.

The derivation you're adding is in `mandelbrot-cli` while you're using `mandelbrot`.

Can you please make the correct adjustment ?

Thanks.
