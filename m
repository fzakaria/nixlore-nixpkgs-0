From: "YievCkim" <YievCkim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/console:_Unable_to_type_=E2=82=AC_in_TTY?=
Date: Sun, 01 Feb 2026 10:16:37 +0000
Message-ID: <484191.c3830816766@nixpkgs.nixlore.dev>
In-Reply-To: <484191@nixpkgs.nixlore.dev>
References: <484191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484191#issuecomment-3830816766
X-GitHub-Login: YievCkim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GamerBene19 if your setup work could you share your configuration with me because.  I have tried that:

```
   console.useXkbConfig = true;
   services.xserver.xkb.layout = "fr";
   console.font = "Lat2-Terminus16";
```

 it worked a short time just after 
nixos-rebuild switch

But after the system reboot the console does not work anymore.

I tried several font and nothing work. The only difference I have with you  is my layout. Maybe something broken with fr layout.

Does it work for you now ?
