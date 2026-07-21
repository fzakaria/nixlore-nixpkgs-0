From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatsapp-for-mac: 2.26.20.78 -> 2.26.21.15
Date: Tue, 21 Jul 2026 22:29:06 +0000
Message-ID: <524752.c5039674384@nixpkgs.nixlore.dev>
In-Reply-To: <524752@nixpkgs.nixlore.dev>
References: <524752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524752#issuecomment-5039674384
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does anyone knows how I could setup automatic updates ? I heard about RyanTM, but I don't exactly know where to look and how to automatically grab the latest version for the whatsapp bin.

Checking [the log](https://nixpkgs-update-logs.nix-community.org/whatsapp-for-mac/2026-07-11.log) it seems it fails to build since @r-ryantm runs on a `x86_64-linux` machine, but the package is only for `aarch64-darwin`.
