From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions: update-extensions.py: format with ruff
Date: Wed, 27 May 2026 07:04:15 +0000
Message-ID: <524696.rc3309049595@nixpkgs.nixlore.dev>
In-Reply-To: <524696.patch.4a4a6b9e3988@nixpkgs.nixlore.dev>
References: <524696@nixpkgs.nixlore.dev> <524696.patch.4a4a6b9e3988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524696#discussion_r3309049595
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py

`nix run nixpkgs#black pkgs/desktops/gnome/extensions/update-extensions.py` (black 25.1.0) reverts this change specifically.
