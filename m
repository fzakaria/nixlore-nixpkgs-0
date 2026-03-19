From: "steelman" <steelman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/xserver: `xserver.nix` doesn't enable any window manager by default
Date: Thu, 19 Mar 2026 15:54:26 +0000
Message-ID: <501127.c4091208776@nixpkgs.nixlore.dev>
In-Reply-To: <501127@nixpkgs.nixlore.dev>
References: <501127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501127#issuecomment-4091208776
X-GitHub-Login: steelman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You also need to enable at least one desktop or window manager. Otherwise, you can only log into a plain undecorated xterm window. 

The problem is, I couldn't log in at all. Not even into an undecorated xterm which would:

a) be functionally equivalent to a text console I had to use,
b) clearly indicate I had to do something more,
c) but without a blatant denial of service.

> If there were, every user that doesn't want to use that, would be forced to manually disable the default desktop environment, window manager and enable what they want instead. So, this will probably make a lot of people angry.

Do you think users aren't going to get angry when the can't log in at all? For as long as I can remember distros have managed to provide sane defaults and no one has ever been angry that they had to do something if they didn't like twm.

> nixos-generate-config should include some example, though

Yes, or even a few of them. Or maybe `nixos-install` should report an error if `services.xserver.enable` is set but no window manager is selected. I don't know. But the current state kind of sucks. And if I weren't sick and had time to fool around I would be “angry”.
