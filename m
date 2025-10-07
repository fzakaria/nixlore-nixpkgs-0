From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] gegl: 0.4.62 -> 0.4.64
Date: Tue, 07 Oct 2025 07:07:05 +0000
Message-ID: <448806.c3375492711@nixpkgs.nixlore.dev>
In-Reply-To: <448806@nixpkgs.nixlore.dev>
References: <448806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448806#issuecomment-3375492711
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Seems to be a sandbox problem, it says :

`error: derivation '/nix/store/gqa28692bqrmdafp0zkpm5vpai5n2rh8-gmic-qt-gimp-3.5.0.drv' specifies a sandbox profile, but this is only allowed when 'sandbox' is 'relaxed'`

I'll trigger a GHA rebuild with `relaxed` and see how it goes.
