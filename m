From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunvox: added desktop entry for application launchers
Date: Sat, 25 Oct 2025 14:47:57 +0000
Message-ID: <455561.r3380062060@nixpkgs.nixlore.dev>
In-Reply-To: <455561@nixpkgs.nixlore.dev>
References: <455561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455561#pullrequestreview-3380062060
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please use `makeDesktopItem` and `copyDesktopItems`.

You can check the [section on `makeDesktopItem` in the Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#trivial-builder-makeDesktopItem), in particular `Example 287. Usage 2 of makeDesktopItem`, and search in Nixpkgs for examples of how these are used in practice.
