From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sideband: 1.9.7 -> 2.0.0
Date: Wed, 22 Jul 2026 19:35:45 +0000
Message-ID: <541195.rc3633242572@nixpkgs.nixlore.dev>
In-Reply-To: <541195.patch.5910e1cf0efa@nixpkgs.nixlore.dev>
References: <541195@nixpkgs.nixlore.dev> <541195.patch.5910e1cf0efa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541195#discussion_r3633242572
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sideband/package.nix b/pkgs/by-name/si/sideband/package.nix
> @@ -1,21 +1,21 @@
>  {
>    lib,
> -  python3Packages,
> +  python313Packages,

can we add a comment here why python313Packages and not python3Packages?

(I removed this PR from the merge queue, but as soon as the comment is added, @drupol can put it back, thanks)
