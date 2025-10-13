From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chez: unconditional runtime crash on Darwin architectures
Date: Mon, 13 Oct 2025 02:03:31 +0000
Message-ID: <451203.c3395634674@nixpkgs.nixlore.dev>
In-Reply-To: <451203@nixpkgs.nixlore.dev>
References: <451203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451203#issuecomment-3395634674
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In terms of config, there are only a few real changes:
1. `--enable-libffi`
2. `ZUO=zuo`
3. `ZLIB=`
4. `LZ4=`
5. Moving CLAGS appending to configure script
6. `CC_FOR_BUILD=cc`

Looking at the Hydra logs Darwin stdenv isn't appending anything else.
