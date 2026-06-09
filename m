From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cppcheck: 2.18.3 -> 2.21.0
Date: Tue, 09 Jun 2026 15:36:07 +0000
Message-ID: <529946.rc3381923188@nixpkgs.nixlore.dev>
In-Reply-To: <529946.patch.e42a1fcc6ce1@nixpkgs.nixlore.dev>
References: <529946@nixpkgs.nixlore.dev> <529946.patch.e42a1fcc6ce1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529946#discussion_r3381923188
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ay/ayatana-indicator-display/package.nix b/pkgs/by-name/ay/ayatana-indicator-display/package.nix
> @@ -2,6 +2,7 @@
>    stdenv,
>    lib,
>    gitUpdater,
> +  fetchpatch,

(Now) unused.
