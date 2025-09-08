From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limine: disable zerocallusedregs on loongarch64/riscv64
Date: Mon, 08 Sep 2025 16:53:22 +0000
Message-ID: <441249.c3267152029@nixpkgs.nixlore.dev>
In-Reply-To: <441249@nixpkgs.nixlore.dev>
References: <441249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441249#issuecomment-3267152029
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually, this seems to be only because of `zerocallusedregs` hardening being missing on loongarch64/riscv64
