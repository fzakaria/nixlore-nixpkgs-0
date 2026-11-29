From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sjmcl: init at 1.5.0
Date: Sun, 29 Nov 2026 10:29:29 +0000
Message-ID: <594593.rc4731013904@nixpkgs.nixlore.dev>
In-Reply-To: <594593.patch.adfc8ababacf@nixpkgs.nixlore.dev>
References: <594593@nixpkgs.nixlore.dev> <594593.patch.adfc8ababacf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594593#discussion_r4731013904
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sj/sjmcl/package.nix b/pkgs/by-name/sj/sjmcl/package.nix

Prefer `--prefix LD_LIBRARY_PATH :` instead of `--set` so we don't clobber a user's existing `LD_LIBRARY_PATH`.

nit: a short comment explaining why `APPIMAGE` is set (e.g. disabling the built-in updater) would also be helpful for future maintainers.
