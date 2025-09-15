From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: NVIDIA version 570.181
Date: Mon, 15 Sep 2025 21:04:52 +0000
Message-ID: <440006.c3293949789@nixpkgs.nixlore.dev>
In-Reply-To: <440006@nixpkgs.nixlore.dev>
References: <440006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440006#issuecomment-3293949789
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ooof, seems like this issue has been re-introduced, maybe by upstream?...  interestingly though I can `curl` the `us.` sub-domain on the same device and it results in a complete download of the `.run` file.

So perhaps it ain't upstream, nor openssl, that's totally to blame but something odd with `fetchurl` error/redirect handling.

Currently I be trying the [trick](https://github.com/NixOS/nixpkgs/issues/440006#issuecomment-3256750565) suggested by @magicquark and if that doesn't work will report back with additional details.
