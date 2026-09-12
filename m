From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: 1.9.0 -> 1.9.1
Date: Sat, 12 Sep 2026 15:29:14 +0000
Message-ID: <562613.rc3996670149@nixpkgs.nixlore.dev>
In-Reply-To: <562613.patch.e41b3b0baca5@nixpkgs.nixlore.dev>
References: <562613@nixpkgs.nixlore.dev> <562613.patch.e41b3b0baca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562613#discussion_r3996670149
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-tuwunel/package.nix b/pkgs/by-name/ma/matrix-tuwunel/package.nix
> @@ -11,9 +11,6 @@
>    nix-update-script,
>    testers,
>    matrix-tuwunel,
> -  # upstream tuwunel enables jemalloc by default, so we follow suit

Why are we removing this jemalloc stuff?
