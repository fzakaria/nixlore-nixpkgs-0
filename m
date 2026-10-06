From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3.13Packages.torch with CUDA (sm_120 / Blackwell, RTX 50xx) not covered by cache.nixos-cuda.org
Date: Tue, 06 Oct 2026 03:17:47 +0000
Message-ID: <555389.c6008625961@nixpkgs.nixlore.dev>
In-Reply-To: <555389@nixpkgs.nixlore.dev>
References: <555389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555389#issuecomment-6008625961
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, somehow missed this first time around, but we don't actually officially cache packages with `cudaCapabilities` set, and neither does Flox iirc. 

We only cache the default set of `cudaCapabilities`.
