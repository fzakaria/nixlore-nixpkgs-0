From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic: use oo7 for Secret portal
Date: Tue, 07 Jul 2026 14:57:45 +0000
Message-ID: <539086.c4905191836@nixpkgs.nixlore.dev>
In-Reply-To: <539086@nixpkgs.nixlore.dev>
References: <539086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539086#issuecomment-4905191836
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps only disabling gnome keyring should be predicated on stateVersion as opposed to this change altogether.

IIUC only one service can bind to the secret service dbus path at any time, so that would race
