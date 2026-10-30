From: "janvhs" <janvhs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix GNOME Initial Setup
Date: Fri, 30 Oct 2026 21:22:37 +0000
Message-ID: <581083.c6533735541@nixpkgs.nixlore.dev>
In-Reply-To: <581083@nixpkgs.nixlore.dev>
References: <581083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581083#issuecomment-6533735541
X-GitHub-Login: janvhs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arguably in the gnome module, gnome-initial-setup could be disabled by default, because most people should define users via their `configuration.nix`. It does however provide a nice safety guard for people that don't use the official GUI installer snd forget to define a user.

https://github.com/NixOS/nixpkgs/blob/3734c368e63f288c9a6da30da1a8e98b538a8ec6/nixos/modules/services/desktop-managers/gnome.nix#L386
