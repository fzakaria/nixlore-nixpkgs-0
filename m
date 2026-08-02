From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg-full-8.1.2: failed checking for nvcc
Date: Sun, 02 Aug 2026 00:16:33 +0000
Message-ID: <548167.c5154145761@nixpkgs.nixlore.dev>
In-Reply-To: <548167@nixpkgs.nixlore.dev>
References: <548167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548167#issuecomment-5154145761
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `ERROR: failed checking for nvcc.`

Thats related to cuda ~how does your nixpkgs cuda config look like?~

Edit: Seems to be intruduced by #537844, temp fix would be to either turn `withCudaLLVM` or `withCudaNVCC` off.
