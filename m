From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: use absolute path in thumbnailer files
Date: Tue, 03 Feb 2026 18:38:37 +0000
Message-ID: <480060.c3843007422@nixpkgs.nixlore.dev>
In-Reply-To: <480060@nixpkgs.nixlore.dev>
References: <480060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480060#issuecomment-3843007422
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @jtojnar, since you are familiar with [pkgs/by-name/gn/gnome-desktop/bubblewrap-paths.patch](https://github.com/NixOS/nixpkgs/blob/41965737c1797c1d83cfb0b644ed0840a6220bd1/pkgs/by-name/gn/gnome-desktop/bubblewrap-paths.patch), do you think it makes sense to add binding `~/.nix-profile/bin` to the patch? This would be an alternative solution to modifying all these packages like this PR.
