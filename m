From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxPackages.systemd: init
Date: Sat, 21 Nov 2026 23:12:28 +0000
Message-ID: <569853.c7070717802@nixpkgs.nixlore.dev>
In-Reply-To: <569853@nixpkgs.nixlore.dev>
References: <569853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569853#issuecomment-7070717802
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure that the file position tracking is just not fully sound here and the spurious testing/nodes.nix entry is actually your definition in module-list.nix as described in systemd's readme.

I guess we want `mkDefault` in the nsresourced test and update the readme to use `linuxPackages.systemdTest`.
