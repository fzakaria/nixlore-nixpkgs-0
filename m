From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pyrefly
Date: Mon, 09 Nov 2026 03:49:37 +0000
Message-ID: <585245.c6731777995@nixpkgs.nixlore.dev>
In-Reply-To: <585245@nixpkgs.nixlore.dev>
References: <585245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/585245#issuecomment-6731777995
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hydra does not queue up updates instantly. next time nixos-unstable is "evaled", it'll pick up that pr and try to build the fixed version, and you'll get the fix next time the nixos-unstable channel advances to a free nixpkge commit. see how there's a queued build for nixpkgs-unstable at the bottom of https://hydra.nixos.org/job/nixpkgs/unstable/pyrefly.x86_64-linux
