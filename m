From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: 6.0.0 crashes with `Settings schema 'org.gtk.Settings.FileChooser' is not installed`
Date: Mon, 13 Apr 2026 15:59:32 +0000
Message-ID: <509315.c4237819074@nixpkgs.nixlore.dev>
In-Reply-To: <509315@nixpkgs.nixlore.dev>
References: <509315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509315#issuecomment-4237819074
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I can reproduce this with a minimal gnome NixOS installation

```
          services.xserver.enable = true;
          services.xserver.displayManager.gdm.enable = true;
          services.xserver.desktopManager.gnome.enable = true;
```

Maybe @NixOS/gnome team would have idea?
