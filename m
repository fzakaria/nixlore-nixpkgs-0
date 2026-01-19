From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimageTools: unset QT_PLUGIN_PATH to avoid conflict between QT versions packaged by system & appimage
Date: Mon, 19 Jan 2026 19:14:20 +0000
Message-ID: <481707.r3679314631@nixpkgs.nixlore.dev>
In-Reply-To: <481707@nixpkgs.nixlore.dev>
References: <481707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481707#pullrequestreview-3679314631
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yeah, we do this a few places in the tree already for very similar reasons:

https://github.com/NixOS/nixpkgs/blob/176d49999d5f4f18c2188d57a3cd2c73b14a0ced/pkgs/by-name/en/enpass/package.nix#L124
https://github.com/NixOS/nixpkgs/blob/176d49999d5f4f18c2188d57a3cd2c73b14a0ced/pkgs/by-name/qu/qutebrowser/package.nix#L149
https://github.com/NixOS/nixpkgs/blob/176d49999d5f4f18c2188d57a3cd2c73b14a0ced/pkgs/by-name/_0/_010editor/package.nix#L54
https://github.com/NixOS/nixpkgs/blob/176d49999d5f4f18c2188d57a3cd2c73b14a0ced/pkgs/applications/virtualization/virtualbox/default.nix#L247
https://github.com/NixOS/nixpkgs/blob/176d49999d5f4f18c2188d57a3cd2c73b14a0ced/pkgs/by-name/zo/zoom-us/package.nix#L243
https://github.com/NixOS/nixpkgs/blob/176d49999d5f4f18c2188d57a3cd2c73b14a0ced/pkgs/by-name/st/starc/package.nix#L30
https://github.com/NixOS/nixpkgs/blob/176d49999d5f4f18c2188d57a3cd2c73b14a0ced/pkgs/by-name/li/lightburn/package.nix#L81
https://github.com/NixOS/nixpkgs/blob/176d49999d5f4f18c2188d57a3cd2c73b14a0ced/pkgs/by-name/pr/protonup-qt/package.nix#L29
https://github.com/NixOS/nixpkgs/blob/176d49999d5f4f18c2188d57a3cd2c73b14a0ced/pkgs/by-name/an/anki-bin/package.nix#L87

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
