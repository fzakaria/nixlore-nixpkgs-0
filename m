From: "jacobeulogio" <jacobeulogio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: libstdc++.so.6: cannot open shared object file when using bash tool
Date: Sun, 10 Aug 2025 12:50:15 +0000
Message-ID: <432051.c3172608392@nixpkgs.nixlore.dev>
In-Reply-To: <432051@nixpkgs.nixlore.dev>
References: <432051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432051#issuecomment-3172608392
X-GitHub-Login: jacobeulogio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@delafthi just tested only using  `stdenv.mkDerivation`  + defining `LD_LIBRARY_PATH` and removed `autoPatchelfHook`  and `stdenv.cc.cc.lib` from`buildInputs`. Bash commands are still indeed working
