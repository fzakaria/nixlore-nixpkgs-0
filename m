From: "bodby" <bodby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch fails with "no such user" errors when using nixos-init & userborn & mutable OverlayFS /etc
Date: Thu, 15 Oct 2026 00:23:09 +0000
Message-ID: <480020.c6181463911@nixpkgs.nixlore.dev>
In-Reply-To: <480020@nixpkgs.nixlore.dev>
References: <480020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480020#issuecomment-6181463911
X-GitHub-Login: bodby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into a similar issue when installing NixOS on a fresh drive. `nixos-enter` wouldn't let me enter as root because no users existed, and I had to manually copy the generated `/etc/passwd` and `/etc/group` to `/.rw-etc/upper/`.
