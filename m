From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-26.05] linuxPackages.nvidiaPackages.production: 595.71.05 -> 595.112.07
Date: Sun, 22 Nov 2026 15:51:02 +0000
Message-ID: <591719.c7081620351@nixpkgs.nixlore.dev>
In-Reply-To: <591719@nixpkgs.nixlore.dev>
References: <591719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591719#issuecomment-7081620351
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> may be best to already bump to the currently recommended version

This is the latest release in the 595 line of drivers, which remains supported until March 2027. NixOS 26.05 support ends towards the new year (end of December 2026), so we're good.

NixOS 26.11 will ship with driver version 620.73.04 as per https://github.com/NixOS/nixpkgs/pull/583684#issuecomment-7063931528
