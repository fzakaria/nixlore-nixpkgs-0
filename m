From: "Soveu" <Soveu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nsncd: /var/run/nscd/socket cannot be created
Date: Fri, 22 Aug 2025 16:23:38 +0000
Message-ID: <432251.c3214937221@nixpkgs.nixlore.dev>
In-Reply-To: <432251@nixpkgs.nixlore.dev>
References: <432251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432251#issuecomment-3214937221
X-GitHub-Login: Soveu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
soveu@gaming ~> file /run
/run: directory

soveu@gaming ~> file /var/run
/var/run: directory

soveu@gaming ~> ls /run
avahi-daemon   credentials     gdm   lvm            pppd        udev     wrappers
binfmt         cryptsetup      keys  motd.d         resolvconf  udisks2
boltd          current-system  lock  mount          systemd     user
booted-system  dbus            log   opengl-driver  tmpfiles.d  utmp

soveu@gaming ~> ls /var/run
gdm  NetworkManager

soveu@gaming ~>
```

Okay, that is... concerning
