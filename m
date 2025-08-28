From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Move all stdenv lookups out of mkDerivation
Date: Thu, 28 Aug 2025 12:05:32 +0000
Message-ID: <431756.rc2307200567@nixpkgs.nixlore.dev>
In-Reply-To: <431756.rc2270577382@nixpkgs.nixlore.dev>
References: <431756@nixpkgs.nixlore.dev> <431756.rc2270577382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431756#discussion_r2307200567
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -544,9 +600,14 @@ let
>              # This parameter is sometimes a string, sometimes null, and sometimes a list, yuck

Ah, sorry, I wasn't fast enough here. I guess, such trivial change can be done any time later :)
