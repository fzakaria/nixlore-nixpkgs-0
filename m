From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pvz-portable{,-unwrapped}: init at 0.1.19
Date: Sun, 08 Mar 2026 07:46:55 +0000
Message-ID: <491173.rc2901498546@nixpkgs.nixlore.dev>
In-Reply-To: <491173.rc2901488016@nixpkgs.nixlore.dev>
References: <491173@nixpkgs.nixlore.dev> <491173.rc2901488016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491173#discussion_r2901498546
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pv/pvz-portable/package.nix b/pkgs/by-name/pv/pvz-portable/package.nix

My reason is that the game will probably work as long as everything in `buildInputs` works. The upstream also claims that they aim to have the game support many platforms, so I think it is safe to say that the game supports every platform that its dependencies support and that any unsupported platform is considered a bug.
