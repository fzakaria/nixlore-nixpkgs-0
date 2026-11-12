From: "Noi0103" <Noi0103@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport 26.05] python3Packages.certifi: 2026.01.04 -> 2026.10.23
Date: Thu, 12 Nov 2026 15:51:42 +0000
Message-ID: <587215.rc4552770766@nixpkgs.nixlore.dev>
In-Reply-To: <587215.patch.9f742e6379b9@nixpkgs.nixlore.dev>
References: <587215@nixpkgs.nixlore.dev> <587215.patch.9f742e6379b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587215#discussion_r4552770766
X-GitHub-Login: Noi0103
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/certifi/default.nix b/pkgs/development/python-modules/certifi/default.nix

I am not sure if the nix package is actually affected by the following GHSA since it removes the bundled certs.
https://github.com/advisories/GHSA-6q48-6c7w-9gw2
