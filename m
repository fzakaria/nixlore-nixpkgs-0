From: "jacobeulogio" <jacobeulogio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: libstdc++.so.6: cannot open shared object file when using bash tool
Date: Sun, 10 Aug 2025 13:44:28 +0000
Message-ID: <432051.c3172643036@nixpkgs.nixlore.dev>
In-Reply-To: <432051@nixpkgs.nixlore.dev>
References: <432051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432051#issuecomment-3172643036
X-GitHub-Login: jacobeulogio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@jacobeulogio](https://github.com/jacobeulogio) could you also try, if using `stdenv.mkDerivation` + `autoPatchelfHook` also fixes the issue. I think this would be the more elegant solution.

@delafthi using `stdenv.mkDerivation` + `autoPatchelfHook` doesn't seem to work. Same issue happens

Then again I am a nix noob and might be doing something wrong.
