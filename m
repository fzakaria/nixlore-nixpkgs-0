From: "ValeZAA" <ValeZAA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libldac-dec: switch to Sony AOSP source via open-vela
Date: Thu, 09 Jul 2026 08:46:47 +0000
Message-ID: <507189.c4923275975@nixpkgs.nixlore.dev>
In-Reply-To: <507189@nixpkgs.nixlore.dev>
References: <507189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507189#issuecomment-4923275975
X-GitHub-Login: ValeZAA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Question. Decoder actually needs 128 samples of initial decoder delay stripped. Is that done? It is done in ffmpeg fork here, "set delay"

https://github.com/librempeg/librempeg/commits/e6864b1ec6df861ff4001fe875cdf77038e4be73/libavcodec/ldacdec.c
