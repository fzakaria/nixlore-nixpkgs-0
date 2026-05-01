From: "secretmango" <secretmango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apparmor: non-absolute PAM modulePath "pam_nologin.so" is unsupported
Date: Fri, 01 May 2026 20:24:59 +0000
Message-ID: <513970.c4361463311@nixpkgs.nixlore.dev>
In-Reply-To: <513970@nixpkgs.nixlore.dev>
References: <513970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513970#issuecomment-4361463311
X-GitHub-Login: secretmango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

weirdly enough, I have about the same packages on 3 different systems, all running apparmor with the following configuration, and it is only happening on the one using flakes

```nix
security.apparmor.enable = true;
services.dbus.apparmor = "enabled";
services.dbus.implementation = "broker";
security.apparmor.killUnconfinedConfinables = true;
```

all use KDE Plasma and plasma-login-manager which might add things to PAM?
