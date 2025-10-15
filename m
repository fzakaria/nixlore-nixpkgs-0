From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2025-10-07
Date: Wed, 15 Oct 2025 21:48:43 +0000
Message-ID: <449539.c3408427949@nixpkgs.nixlore.dev>
In-Reply-To: <449539@nixpkgs.nixlore.dev>
References: <449539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449539#issuecomment-3408427949
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [ ]  `python3Packages.mercantile` started to fail many tests reproducibly
>       example log: https://hydra.nixos.org/build/309735840/nixlog/1/tail
>       maintainer: @sikmir
>       affects ~200 builds

It's caused by python3Packages.click update from 8.1.8 to 8.2.1. But I see no problem with cli tool during brief check, so maybe we can disable broken tests.
