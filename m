From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] nixos/sniffnet: install package when enabled
Date: Sat, 20 Jun 2026 04:28:32 +0000
Message-ID: <533485.c4756450353@nixpkgs.nixlore.dev>
In-Reply-To: <533485@nixpkgs.nixlore.dev>
References: <533485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533485#issuecomment-4756450353
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally we should according to the backport guidelines which mention running `nix-instantiate --eval -A lib.trivial.oldestSupportedRelease` says on master, `25.11`.

But people lose interest in maintaining old stable after a new release. There were many backports after 26.05 released. https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+25.11+in%3Atitle+created%3A%3E2026-06-01+

I've read somewhere but can't find it but we do 1 month of security updates to the old stable. EDIT: found it https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/chromium/README.md#backports
