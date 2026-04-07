From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] groff: 1.23.0 -> 1.24.1
Date: Tue, 07 Apr 2026 14:04:07 +0000
Message-ID: <481765.c4199554618@nixpkgs.nixlore.dev>
In-Reply-To: <481765@nixpkgs.nixlore.dev>
References: <481765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481765#issuecomment-4199554618
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for raising this, @vcunat.

Do you know if there have been recent changes to the cflags nix uses and whether it's been bumped to gnu23 somewhat recently?

What's the best way to test the following addition to the groff package.nix on Hydra?

`env.NIX_CFLAGS_COMPILE = "-std=gnu11";`
