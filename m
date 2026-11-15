From: "ginkogruen" <ginkogruen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: deprecate jack.enable
Date: Sun, 15 Nov 2026 12:32:58 +0000
Message-ID: <582717.c6894370592@nixpkgs.nixlore.dev>
In-Reply-To: <582717@nixpkgs.nixlore.dev>
References: <582717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582717#issuecomment-6894370592
X-GitHub-Login: ginkogruen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm looking for guidance on how to use `pw-jack` to replace `pipewire.jack.enable`. In my case for using `supercollider`.

Without the option enabled `supercollider` fails to boot the audio server for me. I'd like to adjust but I'm not sure how to approach this or how the `pw-jack` wrapper is meant to be used.
I also don't know much about the how the audio ecosystem works on Linux I just like to make some sounds.

EDIT:

I did some further searching and apparently launching the SuperCollider IDE with JACK support is simply doing `pw-jack scide`. So that at least works.

Is this something I just have to do on my user-side or is this something that could be done in the `supercollider` package itself?
