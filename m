From: "tb148" <tb148@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.oxygen: oxygen-demo5 crashes
Date: Thu, 13 Aug 2026 16:00:22 +0000
Message-ID: <552327.c5282991800@nixpkgs.nixlore.dev>
In-Reply-To: <552327@nixpkgs.nixlore.dev>
References: <552327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552327#issuecomment-5282991800
X-GitHub-Login: tb148
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I noticed that the exact reproduction requirement isn't simply "set `QT_STYLE_OVERRIDE` to `Oxygen`", you may also need to set the style to `Oxygen` in `qt5ct.conf`. I also noticed that, if you set the style to something else, then qt5ct starts up normally, but when you change the style to Oxygen in the GUI, the preview doesn't change, unlike other styles.)

> This looks insane. Try `nix-store --verify --repair --check-contents`.

Here is the output of that command:
```
reading the Nix store...
checking path existence...
checking link hashes...
checking store hashes...
```
And qt5ct still crashes after it.
