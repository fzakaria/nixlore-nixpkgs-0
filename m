From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] x{11perf,calc,compmgr,eyes}: refactor and move to pkgs/by-name from xorg namespace
Date: Wed, 24 Sep 2025 16:32:20 +0000
Message-ID: <442325.c3329790531@nixpkgs.nixlore.dev>
In-Reply-To: <442325@nixpkgs.nixlore.dev>
References: <442325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442325#issuecomment-3329790531
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x11perfcomp from contains a `#! /bin/sh` shebang, but i couldn't get patchShebangs to fix it
i tried every sensible combination of removing the extra space in different phases and manually calling patchShebangs
