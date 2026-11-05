From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.licenses.helpers: handle string and list licenses correctly
Date: Thu, 05 Nov 2026 17:49:04 +0000
Message-ID: <574361.c6665117638@nixpkgs.nixlore.dev>
In-Reply-To: <574361@nixpkgs.nixlore.dev>
References: <574361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574361#issuecomment-6665117638
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `nixpkgs.release-checks`: https://hydra.nixos.org/job/nixos/unstable-small/nixpkgs.release-checks.
Reverting.
