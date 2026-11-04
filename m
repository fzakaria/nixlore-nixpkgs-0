From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.{choreographer,kaleido,plotly}: updates
Date: Wed, 04 Nov 2026 17:11:23 +0000
Message-ID: <575385.c6637013227@nixpkgs.nixlore.dev>
In-Reply-To: <575385@nixpkgs.nixlore.dev>
References: <575385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575385#issuecomment-6637013227
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `multiqc` seems like true breakage (might need a patch sent upstream to use kaleido >=1.0), the others look unrelated

I was able to fork off kaleido 0.2.1 as `python3Packages.kaleido_0`.

This all is a moot point until I can figure out a browser package that works on both Linux and Darwin and which speaks the Chrome DevTools Protocol.

I'm going to start an upstream discussion about possibly linking `skia` instead (chromium's rendering engine).
