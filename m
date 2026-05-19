From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vinyl-cache: 9.0.0 -> 9.0.1
Date: Tue, 19 May 2026 23:26:31 +0000
Message-ID: <522042.rc3270301586@nixpkgs.nixlore.dev>
In-Reply-To: <522042.rc3270273049@nixpkgs.nixlore.dev>
References: <522042@nixpkgs.nixlore.dev> <522042.rc3270273049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522042#discussion_r3270301586
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/vinyl-cache/default.nix b/nixos/modules/services/web-servers/vinyl-cache/default.nix

Additionally, as `RuntimeDirectory` points to `/run/`, this only happen to work because `/var/run/` is a symlink to `/run/`.
