From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Sun, 09 Nov 2025 12:58:35 +0000
Message-ID: <456521.c3508276148@nixpkgs.nixlore.dev>
In-Reply-To: <456521@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#issuecomment-3508276148
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is just a PHP web application, it should work on every system as it doesn't use any OS specific functions.

If you want it to be cached by Hydra so users don't need to build it every time, the `meta.platforms` should be set. ([ref](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#new-packages)). If it builds on everything, you could use `platforms = lib.platforms.all;`
