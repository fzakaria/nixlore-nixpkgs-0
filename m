From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] positron-bin: 2026.01.0-147 -> 2026.02.0-139
Date: Wed, 11 Feb 2026 15:43:24 +0000
Message-ID: <488685.rc2794012049@nixpkgs.nixlore.dev>
In-Reply-To: <488685.rc2785129336@nixpkgs.nixlore.dev>
References: <488685@nixpkgs.nixlore.dev> <488685.rc2785129336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488685#discussion_r2794012049
X-GitHub-Login: b-rodrigues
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

I checked upstream, they don’t provide the universal dmg anymore. @detroyejr I suppose we would only provide the arm64 binary? https://nixos.org/manual/nixos/unstable/release-notes#sec-nixpkgs-release-25.05
