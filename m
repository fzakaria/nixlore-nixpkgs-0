From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.acpi_call: install module through modules_install
Date: Wed, 21 Oct 2026 16:53:36 +0000
Message-ID: <575394.c6321577463@nixpkgs.nixlore.dev>
In-Reply-To: <575394@nixpkgs.nixlore.dev>
References: <575394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575394#issuecomment-6321577463
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so this didn't fix anything when I rebased it on nixos-unstable idk check it out https://github.com/bohanubis/bohnixpkgs/tree/nixos-unstable-bohnixpkgs maybe I am wrong I tried with 7_2 7_3 latest and testing

So I built this old style by cherry picking the commit on top of nixos-unstable (02c087f3fe673c9e317f206a627cb6b910336dbe) in a local nixpkgs checkout and pointing my system at that.
I can confirm that it builds. Will reboot my system soon to see if everything is fine.
