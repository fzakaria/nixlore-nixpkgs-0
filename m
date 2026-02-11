From: "Initsnow" <Initsnow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] czkawka: Fix Krokiet GUI startup on Wayland
Date: Wed, 11 Feb 2026 14:23:43 +0000
Message-ID: <487201.rc2793581246@nixpkgs.nixlore.dev>
In-Reply-To: <487201.rc2792503487@nixpkgs.nixlore.dev>
References: <487201@nixpkgs.nixlore.dev> <487201.rc2792503487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487201#discussion_r2793581246
X-GitHub-Login: Initsnow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cz/czkawka/package.nix b/pkgs/by-name/cz/czkawka/package.nix
> @@ -41,10 +45,14 @@ let
>      buildInputs = [
>        atk
>        cairo
> +      fontconfig

It is needed for Chinese characters, and possibly for other CJK characters as well.
