From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clip: 1.0-unstable-2022-07-27 -> 1.0-unstable-2026-03-25
Date: Sun, 15 Nov 2026 10:38:05 +0000
Message-ID: <588152.rc4578027292@nixpkgs.nixlore.dev>
In-Reply-To: <588152.patch.1c7937c08b0a@nixpkgs.nixlore.dev>
References: <588152@nixpkgs.nixlore.dev> <588152.patch.1c7937c08b0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588152#discussion_r4578027292
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clip/default.nix b/pkgs/development/python-modules/clip/default.nix

A date-based `version` should refer the commit timestamp of the  used upstream source (not to the time when the Nixpkgs package definition was last modified). So if such a version changes, I'd expect also `rev` and `hash` for the source fetch to change.
