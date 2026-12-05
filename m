From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talloc: enable strictDeps and structuredAttrs
Date: Sat, 05 Dec 2026 09:30:54 +0000
Message-ID: <597405.rc4810275574@nixpkgs.nixlore.dev>
In-Reply-To: <597405.patch.8e4cbb5dc14f@nixpkgs.nixlore.dev>
References: <597405@nixpkgs.nixlore.dev> <597405.patch.8e4cbb5dc14f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597405#discussion_r4810275574
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/talloc/package.nix b/pkgs/by-name/ta/talloc/package.nix
> @@ -37,7 +40,6 @@ stdenv.mkDerivation rec {
>    buildInputs = [
>      python3
>      readline
> -    libxslt
>      libxcrypt

you can also remove this line
