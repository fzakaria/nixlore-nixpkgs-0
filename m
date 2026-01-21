From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.riscv-model: init at 0.6.6
Date: Wed, 21 Jan 2026 08:00:35 +0000
Message-ID: <480756.c3776672809@nixpkgs.nixlore.dev>
In-Reply-To: <480756@nixpkgs.nixlore.dev>
References: <480756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480756#issuecomment-3776672809
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The derivation looks fine, but I've just realized that the package has been left untouched for the 5 past years...

It's still used in some processors (https://github.com/MichaelBell/tinyQV/blob/main/test/test_cpu.py) and a search finds 193 files on Github (https://github.com/search?q=%22from+riscvmodel%22&type=code). The latest commits in tinyQV are from 2024. So while there are better alternatives it's still the quickest solution to test RISCV instructions.
