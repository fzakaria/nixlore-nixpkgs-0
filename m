From: "lowgos" <lowgos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feishin: 0.12.6 -> 0.20.0
Date: Mon, 25 Aug 2025 07:40:33 +0000
Message-ID: <428283.c3219178755@nixpkgs.nixlore.dev>
In-Reply-To: <428283@nixpkgs.nixlore.dev>
References: <428283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428283#issuecomment-3219178755
X-GitHub-Login: lowgos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~I just noticed something, it seems there is a bug similar to one that was fixed on signal-desktop a while ago, I think it was also a problem that rose up because of an Electron update.~
~When trying to open Feishin on Gnome Wayland (Gnome 48 to be precise) the application doesn't start immediately. You have to click the icon another time to show the window. So in summary, you have to click 2 times to start the program.~

~Here is the issue for signal-desktop: https://github.com/signalapp/Signal-Desktop/issues/6368#issuecomment-2967446268~

After updating the whole system multiple times through a week the problem seems resolved.
