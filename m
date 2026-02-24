From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: opus-tools
Date: Tue, 24 Feb 2026 15:38:50 +0000
Message-ID: <493680.c3952996478@nixpkgs.nixlore.dev>
In-Reply-To: <493680@nixpkgs.nixlore.dev>
References: <493680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493680#issuecomment-3952996478
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quite plausible that the `__opus_check_int_ptr` -> `opus_check_int_ptr` change would happen at a version bump (`1.5.2` -> `1.6.1`), maybe it's been broken since libopus `1.6.0` came out.

There hasn't been an `opus-tools` release since 2018 according to [osuosl](https://ftp.osuosl.org/pub/xiph/releases/opus/?C=M;O=D) and [github](https://github.com/xiph/opus-tools/tags). It seems it's time to get a new release out instead of forcing deps to freeze by the lack of releases of `opus-tools`.
