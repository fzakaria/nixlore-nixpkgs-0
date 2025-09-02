From: "poly2it" <poly2it@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.vllm: 0.9.1 -> 0.10.1.1
Date: Tue, 02 Sep 2025 14:02:50 +0000
Message-ID: <429117.c3245494548@nixpkgs.nixlore.dev>
In-Reply-To: <429117@nixpkgs.nixlore.dev>
References: <429117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429117#issuecomment-3245494548
X-GitHub-Login: poly2it
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It was unmarked as broken. Breakage on unstable!
> 
> What do you mean? `python312Packages.vllm` builds fine for me on `master`.

With CUDA enabled, flashinfer is broken.
