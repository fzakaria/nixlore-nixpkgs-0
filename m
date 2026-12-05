From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 26.11 Upgrade destroyed my system (GRUB error: symbol grub_memcpy not found)
Date: Sat, 05 Dec 2026 01:04:13 +0000
Message-ID: <597629.c7428903242@nixpkgs.nixlore.dev>
In-Reply-To: <597629@nixpkgs.nixlore.dev>
References: <597629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597629#issuecomment-7428903242
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada from a users perspective nixos-rebuild is the command i run after which my system is unusable. So i think it has the responsibility not to do things that break the system.

Currently it works like this:

```
Desktop Session
  \_ Terminal
    \_ Shell
      \_ nixos-rebuild (Kills Desktop Session and therefore itself before completion)
```

My theory is that running it insite screen or tmux in detached mode outside Desktop Session would fix it. I will try that next time.

cc @jmbaur (switch-to-configuration-ng maintainer)
