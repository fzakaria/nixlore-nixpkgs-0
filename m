From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/xserver: `xserver.nix` doesn't enable any window manager by default
Date: Thu, 19 Mar 2026 14:13:31 +0000
Message-ID: <501127.c4090445712@nixpkgs.nixlore.dev>
In-Reply-To: <501127@nixpkgs.nixlore.dev>
References: <501127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501127#issuecomment-4090445712
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's never been a default desktop environment or window manager. This is intentional:

> You also need to enable at least one desktop or window manager.
> Otherwise, you can only log into a plain undecorated xterm window.
> Thus you should pick one or more of the following lines:

From https://nixos.org/manual/nixos/stable/#sec-x11

If there were, every user that doesn't want to use that, would be forced to manually disable the default desktop environment, window manager and enable what they want instead. So, this will probably make a lot of people angry.

nixos-generate-config should include some example, though. I think it used to have a `kde4.enable = true` example, but that got probably lost somewhere during the wayland migration.
