From: "emberdart" <emberdart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] szurubooru: 2.5-unstable-2025-02-11 -> 2.5-unstable-2025-07-19, fix build for python3.13
Date: Sat, 16 Aug 2025 14:00:30 +0000
Message-ID: <427826.c3193687334@nixpkgs.nixlore.dev>
In-Reply-To: <427826@nixpkgs.nixlore.dev>
References: <427826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427826#issuecomment-3193687334
X-GitHub-Login: emberdart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> override the systemd service to use the patched version of it

That's what I think I'm doing by using `.package = pkgsSzuru.szurubooru.server` instead of `.package = pkgs.szurubooru.server`, by referring to the package imported by git rather than the global nixpkgs.

Is there anything additional I should be doing?
