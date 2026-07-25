From: "PRESFIL" <PRESFIL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qbittorrent: Incorrectly displayed theme after #534570
Date: Sat, 25 Jul 2026 07:48:02 +0000
Message-ID: <543610.c5077569755@nixpkgs.nixlore.dev>
In-Reply-To: <543610@nixpkgs.nixlore.dev>
References: <543610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543610#issuecomment-5077569755
X-GitHub-Login: PRESFIL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bug was only reproducible on KDE Plasma 6 with the Breeze theme.
Not reproducible after e2587caef70cea85dd97d7daab492899902dbf5d .
Home-manager was also used, its buggy-working commits https://github.com/nix-community/home-manager/compare/ea0bf49c9d2a9c8f5548d116d63a7a1a35d1193d..32de400b6ac9f43042bca706f4a64f6ad08117e8
