From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: audacity: Crashes with "Unable to initi"... something about "Inappropriate ioctl"
Date: Sun, 04 Jan 2026 16:28:53 +0000
Message-ID: <476865.c3708227599@nixpkgs.nixlore.dev>
In-Reply-To: <476865@nixpkgs.nixlore.dev>
References: <476865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476865#issuecomment-3708227599
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `GDK_BACKEND=wayland audacity` work for you?

It seems like audacity defaults to x11 in nixpkgs due to it leaking memory under wayland: #381856.
