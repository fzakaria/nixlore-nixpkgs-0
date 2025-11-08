From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud-notify_push: automatically install notify_push nextcloud app
Date: Sat, 08 Nov 2025 21:11:13 +0000
Message-ID: <451501.c3506916140@nixpkgs.nixlore.dev>
In-Reply-To: <451501@nixpkgs.nixlore.dev>
References: <451501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451501#issuecomment-3506916140
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a breaking change to users: I hadn't realized the module now installed the app, I was trying to figure out why my deployment of Nextcloud wasn't updating its apps anymore (as they were _not_ Nix-managed).
