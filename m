From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.command-not-found: init
Date: Mon, 12 Oct 2026 18:55:23 +0000
Message-ID: <512785.rc4251371672@nixpkgs.nixlore.dev>
In-Reply-To: <512785.r5494866869@nixpkgs.nixlore.dev>
References: <512785@nixpkgs.nixlore.dev> <512785.r5494866869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512785#discussion_r4251371672
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/command-not-found/default.nix b/nixos/tests/command-not-found/default.nix

A single file under `nixos/tests` is probably fine for this test, no need for a subdirectory.
