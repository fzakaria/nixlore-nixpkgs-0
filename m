From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] d2: use lib.meta.availableOn instead of meta.available
Date: Wed, 17 Jun 2026 23:12:32 +0000
Message-ID: <532455.rc3432001751@nixpkgs.nixlore.dev>
In-Reply-To: <532455.patch.9fab80f91ec9@nixpkgs.nixlore.dev>
References: <532455@nixpkgs.nixlore.dev> <532455.patch.9fab80f91ec9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532455#discussion_r3432001751
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/d2/d2/package.nix b/pkgs/by-name/d2/d2/package.nix

This only seems to be necessary if there is no expected result for some test. Is this actually a thing that can happen?
