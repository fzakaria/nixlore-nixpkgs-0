From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio: modernize, simplify, and remove unused dependency
Date: Wed, 07 Oct 2026 15:44:24 +0000
Message-ID: <571327.rc4208901393@nixpkgs.nixlore.dev>
In-Reply-To: <571327.rc4208617747@nixpkgs.nixlore.dev>
References: <571327@nixpkgs.nixlore.dev> <571327.rc4208617747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571327#discussion_r4208901393
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
> @@ -279,26 +274,19 @@ let
> [...]
> -    if overrideSrc != { } then
> -      overrideSrc
> -    else
> -      fetchFromGitHub {
> -        repo = "gnuradio";
> -        owner = "gnuradio";
> -        rev = "v${version}";
> -        sha256 = sourceSha256;

It actually already is, the first commit changes this.
