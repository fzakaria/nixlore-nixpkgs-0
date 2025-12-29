From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosh: add withClient to allow perlless server-only builds
Date: Mon, 29 Dec 2025 00:58:39 +0000
Message-ID: <474070.rc2650030342@nixpkgs.nixlore.dev>
In-Reply-To: <474070.rc2646900519@nixpkgs.nixlore.dev>
References: <474070@nixpkgs.nixlore.dev> <474070.rc2646900519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474070#discussion_r2650030342
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mosh/package.nix b/pkgs/by-name/mo/mosh/package.nix
> @@ -15,6 +15,8 @@
>    fetchpatch,
>    withUtempter ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isMusl,
>    libutempter,
> +  # build server binary only when set to true (useful for perlless systems)
> +  withClient ? true,

thanks, fixed!
