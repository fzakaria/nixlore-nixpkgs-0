From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mhabit: 1.21.1+120 -> 1.22.6+133
Date: Sat, 27 Dec 2025 15:36:31 +0000
Message-ID: <474013.rc2649193063@nixpkgs.nixlore.dev>
In-Reply-To: <474013.patch.93277ec7d7b2@nixpkgs.nixlore.dev>
References: <474013@nixpkgs.nixlore.dev> <474013.patch.93277ec7d7b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474013#discussion_r2649193063
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mh/mhabit/package.nix b/pkgs/by-name/mh/mhabit/package.nix
> @@ -1,27 +1,33 @@
>  {
>    lib,
>    fetchFromGitHub,
> -  flutter329,
> +  flutter332,
>    sqlite,
>    libsecret,
> +  _experimental-update-script-combinators,

TIL this exists.
