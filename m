From: "clhodapp" <clhodapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/orca: Screen reader on by default on non-GNOME desktops, cannot be disabled
Date: Sun, 23 Nov 2025 11:38:58 +0000
Message-ID: <462935.c3567856766@nixpkgs.nixlore.dev>
In-Reply-To: <462935@nixpkgs.nixlore.dev>
References: <462935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462935#issuecomment-3567856766
X-GitHub-Login: clhodapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if they might expect the unit to be placed on the system without being "enabled" by creating actual symlink for its want. The idea might be that the user could choose to enable it if they want, in which case the symlink would be created
