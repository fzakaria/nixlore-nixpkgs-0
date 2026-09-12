From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome: don't restart gnome-terminal-server.service on switch
Date: Sat, 12 Sep 2026 17:00:56 +0000
Message-ID: <561338.rc3996924940@nixpkgs.nixlore.dev>
In-Reply-To: <561338.patch.f91967d57577@nixpkgs.nixlore.dev>
References: <561338@nixpkgs.nixlore.dev> <561338.patch.f91967d57577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561338#discussion_r3996924940
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/gnome.nix b/nixos/modules/services/desktop-managers/gnome.nix

GNOME doesn't ship gnome-terminal anymore, so this should probably go in the `gnome-terminal` module instead.
