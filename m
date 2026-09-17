From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Pantheon 9 packaging
Date: Thu, 17 Sep 2026 18:31:16 +0000
Message-ID: <554381.c5719339229@nixpkgs.nixlore.dev>
In-Reply-To: <554381@nixpkgs.nixlore.dev>
References: <554381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554381#issuecomment-5719339229
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

👋 We're currently updating GNOME to version 51 (https://github.com/NixOS/nixpkgs/pull/559510).

GNOME 51 comes with a new version of glib (2.90.0) that currently appears to break Pantheon via `mutter48` (see https://hydra.nixos.org/build/345931039), which reached EOL with GNOME 48 IIUC. Are there any plans to migrate away from this outdated version of mutter?
