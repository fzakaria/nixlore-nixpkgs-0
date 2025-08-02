From: "effleurager" <effleurager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Linux Kernel 6.16
Date: Sat, 02 Aug 2025 09:01:19 +0000
Message-ID: <429888.c3146376112@nixpkgs.nixlore.dev>
In-Reply-To: <429888@nixpkgs.nixlore.dev>
References: <429888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429888#issuecomment-3146376112
X-GitHub-Login: effleurager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra actually can reproduce the build failure: https://hydra.nixos.org/build/303772616

It's falling to run python as it's not a specified dependency, or at least that's the case on my configuration.
