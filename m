From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/binfmt: Avoid adding to extra-sandbox-paths with fixBinary
Date: Thu, 04 Jun 2026 14:45:32 +0000
Message-ID: <494593.c4623231594@nixpkgs.nixlore.dev>
In-Reply-To: <494593@nixpkgs.nixlore.dev>
References: <494593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494593#issuecomment-4623231594
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just randomly noticed this: making static emulators the default imho also requires solving https://github.com/NixOS/nixpkgs/issues/366902 (and the fact that aarch64-linux.pkgsStatic.qemu-user doesn't build currently.)
