From: "PRESFIL" <PRESFIL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: megasync: Segfault after #534570
Date: Sat, 25 Jul 2026 07:47:56 +0000
Message-ID: <543432.c5077569497@nixpkgs.nixlore.dev>
In-Reply-To: <543432@nixpkgs.nixlore.dev>
References: <543432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543432#issuecomment-5077569497
X-GitHub-Login: PRESFIL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bug was only reproducible on KDE Plasma 6 with the Breeze theme.
Not reproducible after e2587caef70cea85dd97d7daab492899902dbf5d .
Home-manager was also used, its buggy-working commits https://github.com/nix-community/home-manager/compare/ea0bf49c9d2a9c8f5548d116d63a7a1a35d1193d..32de400b6ac9f43042bca706f4a64f6ad08117e8
