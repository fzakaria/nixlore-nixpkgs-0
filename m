From: "jackboykin" <jackboykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron: add libva and libkrb5 to the runtime path
Date: Wed, 28 Oct 2026 17:51:57 +0000
Message-ID: <569737.c6476478455@nixpkgs.nixlore.dev>
In-Reply-To: <569737@nixpkgs.nixlore.dev>
References: <569737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569737#issuecomment-6476478455
X-GitHub-Login: jackboykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

independently ran into this software decode issue with vesktop, electron_44 on radeonsi. my local fix of prefixing `LD_LIBRARY_PATH` with libva got vaapi working, which matches this.
