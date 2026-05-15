From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wasmer: 5.0.4 -> 7.1.0, add v8 support
Date: Fri, 15 May 2026 21:03:12 +0000
Message-ID: <516705.c4463618354@nixpkgs.nixlore.dev>
In-Reply-To: <516705@nixpkgs.nixlore.dev>
References: <516705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516705#issuecomment-4463618354
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apart from the ugly darwin fix all looking good to me. Try https://github.com/mxschmitt/action-tmate to get an ineractive macos session on github actions. I still think we should use the makefile if possible, so as not to replicate all the install command in nixpkgs and have to keep them in sync.
