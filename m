From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: unnecessary dependency on swaybg
Date: Sat, 27 Sep 2025 15:30:30 +0000
Message-ID: <446378.c3341860831@nixpkgs.nixlore.dev>
In-Reply-To: <446378@nixpkgs.nixlore.dev>
References: <446378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446378#issuecomment-3341860831
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However I still think there should be an option to disable it with a flag, since many other binary package based distributions have it as optional.

Imho the best thing we could do is make `swaybg` part of `programs.sway.extraPackages` instead. That would still keep it working as intended, whilst removing `swaybg` from the closure.

I don't really think it's worth doing so, but I could see an argument being made for this.
