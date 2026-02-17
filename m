From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cuda_compat
Date: Tue, 17 Feb 2026 18:08:21 +0000
Message-ID: <491419.c3916299570@nixpkgs.nixlore.dev>
In-Reply-To: <491419@nixpkgs.nixlore.dev>
References: <491419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491419#issuecomment-3916299570
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You didn’t configure Nixpkgs correctly for CUDA. Go read the CUDA section of the language frameworks docs for Nixpkgs.

CUDA compat is also only available on Jetson devices. I suspect there are other problems with your setup if (after reading the docs and configuring Nixpkgs correctly) you’re still running into that problem.
