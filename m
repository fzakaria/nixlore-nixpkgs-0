From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.gpu-unlock: init at 2.0.0-unstable-2026-10-28
Date: Fri, 30 Oct 2026 10:27:59 +0000
Message-ID: <580663.c6520503642@nixpkgs.nixlore.dev>
In-Reply-To: <580663@nixpkgs.nixlore.dev>
References: <580663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580663#issuecomment-6520503642
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One fix is still needed: the new `cuda-gpu-unlock` identifier is missing from `doc/redirects.json`. `nix-build -A nixpkgs-manual --no-out-link` fails with:

Fixed in 745cee7
