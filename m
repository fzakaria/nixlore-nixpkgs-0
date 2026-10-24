From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome: don't restart gnome-terminal-server.service on switch
Date: Sat, 24 Oct 2026 15:06:09 +0000
Message-ID: <561338.rc4367518109@nixpkgs.nixlore.dev>
In-Reply-To: <561338.rc3996924940@nixpkgs.nixlore.dev>
References: <561338@nixpkgs.nixlore.dev> <561338.rc3996924940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561338#discussion_r4367518109
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/gnome.nix b/nixos/modules/services/desktop-managers/gnome.nix

This https://github.com/NixOS/nixpkgs/blob/1f53a5ca76fb8715c572f408af5fcf751055e5bf/nixos/modules/programs/gnome-terminal.nix is the file. Alternately, we could append `X-RestartIfChanged=false` to the service file in the package.
