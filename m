From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sjmcl: init at 1.5.0
Date: Sun, 29 Nov 2026 10:29:00 +0000
Message-ID: <594593.rc4731012552@nixpkgs.nixlore.dev>
In-Reply-To: <594593.patch.adfc8ababacf@nixpkgs.nixlore.dev>
References: <594593@nixpkgs.nixlore.dev> <594593.patch.adfc8ababacf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594593#discussion_r4731012552
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sj/sjmcl/package.nix b/pkgs/by-name/sj/sjmcl/package.nix

`glib-networking` is a GIO module (picked up via `GIO_EXTRA_MODULES` by `wrapGAppsHook3` from `buildInputs`), so putting it in `LD_LIBRARY_PATH` here has no effect and can be removed.
