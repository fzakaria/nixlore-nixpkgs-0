From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jagex-launcher: init at 0.1.8
Date: Wed, 09 Sep 2026 19:59:49 +0000
Message-ID: <547255.rc3972491025@nixpkgs.nixlore.dev>
In-Reply-To: <547255.rc3972300265@nixpkgs.nixlore.dev>
References: <547255@nixpkgs.nixlore.dev> <547255.rc3972300265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547255#discussion_r3972491025
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jagex-launcher/package.nix b/pkgs/by-name/ja/jagex-launcher/package.nix

We would love to support Darwin, but we need someone able to test it. Ideally a maintainer who runs it on darwin to keep it playable, since Darwin has a few platform-specific quirks. [runelite (#561568)](https://github.com/NixOS/nixpkgs/pull/561568) is in the exact same boat: we could wire up the Nixpkgs RuneLite with the Jagex Launcher, but it currently also lacks a Darwin maintainer.
