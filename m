From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pond: init at 0-unstable-2025-01-03
Date: Sat, 05 Sep 2026 20:12:51 +0000
Message-ID: <560094.rc3941921372@nixpkgs.nixlore.dev>
In-Reply-To: <560094.patch.1a4054474321@nixpkgs.nixlore.dev>
References: <560094@nixpkgs.nixlore.dev> <560094.patch.1a4054474321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560094#discussion_r3941921372
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pond/package.nix b/pkgs/by-name/po/pond/package.nix

I'm fairly certain we don't need an explicit `gcc` here, stdenv already provides C compilation stuff.
