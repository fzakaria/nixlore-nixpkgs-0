From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: switch after a Nix bump hangs forever on the store migration when a long-lived daemon client (nix-serve/nixd) is connected
Date: Tue, 08 Dec 2026 04:33:12 +0000
Message-ID: <598271.c7506019480@nixpkgs.nixlore.dev>
In-Reply-To: <598271@nixpkgs.nixlore.dev>
References: <598271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598271#issuecomment-7506019480
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case `attic watch-store` was causing the deadlock.
