From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv-unwrapped: 0.41.0 -> 0.42.0
Date: Fri, 06 Nov 2026 01:38:02 +0000
Message-ID: <583691.c6674455955@nixpkgs.nixlore.dev>
In-Reply-To: <583691@nixpkgs.nixlore.dev>
References: <583691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583691#issuecomment-6674455955
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @magicquark 
> 
> Does that mean I should add curl to the buildInputs?

Yes, gate it behind an option though, `curlSupport` that defaults to true.

> If so, which version? curl/curlFull/curlMinimal?

It supports HTTP/3 and content compression with `brotli` and `zstd`; so at least `curl` is required (i.e. not `curlMinimal`)
