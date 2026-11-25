From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ladybird: crashes with SIGILL on CPUs without AVX-512 (built with -march=native)
Date: Wed, 25 Nov 2026 01:16:31 +0000
Message-ID: <592645.c7149381585@nixpkgs.nixlore.dev>
In-Reply-To: <592645@nixpkgs.nixlore.dev>
References: <592645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/592645#issuecomment-7149381585
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling debug logging I do not see `-march=native`, though I do see `-march=x86-64-v2` passed to gcc.
