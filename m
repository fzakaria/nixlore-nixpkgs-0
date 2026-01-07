From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydub: ffmpeg-full -> ffmpeg
Date: Wed, 07 Jan 2026 01:28:59 +0000
Message-ID: <469076.rc2666774074@nixpkgs.nixlore.dev>
In-Reply-To: <469076.rc2666763139@nixpkgs.nixlore.dev>
References: <469076@nixpkgs.nixlore.dev> <469076.rc2666763139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469076#discussion_r2666774074
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydub/default.nix b/pkgs/development/python-modules/pydub/default.nix

It requires ffplay, so `ffmpeg` is the most minimal package we can use.
