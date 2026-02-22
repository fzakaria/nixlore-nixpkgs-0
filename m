From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghostty: Can't enter nix-shell
Date: Sun, 22 Feb 2026 17:50:31 +0000
Message-ID: <493046.c3941438473@nixpkgs.nixlore.dev>
In-Reply-To: <493046@nixpkgs.nixlore.dev>
References: <493046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493046#issuecomment-3941438473
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmmm. Open a discussion upstream and we can discuss it there, but I highly doubt this is a Ghostty issue as we aren't at all in control as to what the shell or `nix-shell` does. Most likely you have some kind of stale state that's trying to create a directory that doesn't exist.
