From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.vllm: 0.9.1 -> 0.10.1.1
Date: Tue, 02 Sep 2025 14:51:40 +0000
Message-ID: <429117.c3245688258@nixpkgs.nixlore.dev>
In-Reply-To: <429117@nixpkgs.nixlore.dev>
References: <429117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429117#issuecomment-3245688258
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > It was unmarked as broken. Breakage on unstable!
> > 
> > 
> > What do you mean? `python312Packages.vllm` builds fine for me on `master`.
> 
> With CUDA enabled, flashinfer is broken.

Yes, this is definitely the case. I opened a PR to update (and hopefully fix it), but I'm blocked.
https://github.com/NixOS/nixpkgs/pull/438056

Feel free to test/contribute there.
