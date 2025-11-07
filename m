From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop: crash on startup when using gpu
Date: Fri, 07 Nov 2025 20:16:02 +0000
Message-ID: <459481.c3504725180@nixpkgs.nixlore.dev>
In-Reply-To: <459481@nixpkgs.nixlore.dev>
References: <459481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459481#issuecomment-3504725180
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, my flake pin for nixpkgs is at rev=`2fb006b87f04c4d3bdf08cfdbc7fab9c13d94a15`

`nixos-unstable` is currently at `ae814fd3904b621d8ab97418f1d0f2eb0d3716f4`

> I can see the window but I do get the same GPU related errors in the logs:

Maybe it's the same issue as in https://github.com/signalapp/Signal-Desktop/issues/6740. Try starting it minimised with `--start-in-tray` option and then once again in different terminal session to see if the window shows up.

> This thread mentions that this issue might be fixed in v7.78.0. https://github.com/signalapp/Signal-Desktop/issues/7507

They seem to be referring to the electron update so it's not relevant to us since we use the electron from nixpkgs anyway.
