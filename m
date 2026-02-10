From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] positron-bin: 2026.01.0-147 -> 2026.02.0-139
Date: Tue, 10 Feb 2026 00:04:55 +0000
Message-ID: <488685.rc2785129336@nixpkgs.nixlore.dev>
In-Reply-To: <488685.patch.c2e6829ec25f@nixpkgs.nixlore.dev>
References: <488685@nixpkgs.nixlore.dev> <488685.patch.c2e6829ec25f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488685#discussion_r2785129336
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/positron-bin/package.nix b/pkgs/by-name/po/positron-bin/package.nix
> @@ -34,17 +34,17 @@ stdenv.mkDerivation {
>      if stdenv.hostPlatform.isDarwin then
>        fetchurl {
>          url = "https://cdn.posit.co/positron/releases/mac/universal/Positron-${version}-universal.dmg";
> -        hash = "sha256-/SBJWQLOq4nEHd0HvwII9HuaSDenkcxGmIqDqTJsfug=";
> +        hash = "";

Hash is empty here.
