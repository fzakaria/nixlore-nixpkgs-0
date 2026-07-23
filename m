From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-desktop-portal: `g_get_system_data_dirs()` ignores system path under UWSM, `XDG_DESKTOP_PORTAL_DIR` workaround needed
Date: Thu, 23 Jul 2026 06:49:37 +0000
Message-ID: <544774.c5055343363@nixpkgs.nixlore.dev>
In-Reply-To: <544774@nixpkgs.nixlore.dev>
References: <544774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544774#issuecomment-5055343363
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We use a different variable for now (#529088):

https://github.com/NixOS/nixpkgs/blob/635f4704a8763b9e5bf86989e400c19951f4d922/nixos/modules/config/xdg/portal.nix#L153

Your session manager probably does not run `dbus-update-activation-environment` to propagate it to user services.
