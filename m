From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] minimal-bootstrap: Cross-compile to any *-linux platform
Date: Mon, 02 Mar 2026 07:04:18 +0000
Message-ID: <494106.rc2870846828@nixpkgs.nixlore.dev>
In-Reply-To: <494106@nixpkgs.nixlore.dev>
References: <494106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494106#discussion_r2870846828
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix

Deleting this file also needs adjustment in release.nix

https://github.com/NixOS/nixpkgs/blob/cf59864ef8aa2e178cccedbe2c178185b0365705/pkgs/top-level/release.nix#L305-L315
