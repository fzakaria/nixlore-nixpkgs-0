From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkvtoolnix: opening file chooser leads to crash
Date: Wed, 19 Nov 2025 09:34:40 +0000
Message-ID: <463016.c3551738811@nixpkgs.nixlore.dev>
In-Reply-To: <463016@nixpkgs.nixlore.dev>
References: <463016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463016#issuecomment-3551738811
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce with `nix-shell --pure -p mkvtoolnix --run mkvtoolnix-gui` with nixpkgs at f73701131350b69308ceca9c0e052491de8445a0.

Since you're showing a GTK error and mkvtoolnix is a Qt application, I guess you have installed some system-wide theme that breaks if the application does not have the GTK environment variables like `GIO_EXTRA_MODULES` and that sort of stuff set.
