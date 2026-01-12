From: "ging-dev" <ging-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pantheon: Custom keyboard shortcut not working
Date: Mon, 12 Jan 2026 05:13:22 +0000
Message-ID: <478319.c3736918281@nixpkgs.nixlore.dev>
In-Reply-To: <478319@nixpkgs.nixlore.dev>
References: <478319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478319#issuecomment-3736918281
X-GitHub-Login: ging-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I see this in journald log:

```log
Jan 12 11:56:48 nixos gnome-session-service[1169]: App io.elementary.settings-daemon.desktop sets X-GNOME-Autostart-Phase, but gnome-session no longer manages session services
```
