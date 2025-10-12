From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud32.packages.apps.gpoddersync: init at 3.13.1
Date: Sun, 12 Oct 2025 20:21:44 +0000
Message-ID: <450804.c3395320234@nixpkgs.nixlore.dev>
In-Reply-To: <450804@nixpkgs.nixlore.dev>
References: <450804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450804#issuecomment-3395320234
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (...) I also ran `nixosTests.nextcloud`.

Is there a way to do this with the new `nix3` / experimental nix commands?
So far I've only found the `nix-build --attrs` way to do so, unless I hackily perform a `nix eval --apply builtins.attrNames --json` and iterate over the results.

Ref: https://github.com/NixOS/nix/issues/7701#issuecomment-3394075663
