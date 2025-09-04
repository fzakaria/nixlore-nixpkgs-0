From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.av: 14.1.0 -> 15.1.0
Date: Thu, 04 Sep 2025 13:12:27 +0000
Message-ID: <435224.rc2322102118@nixpkgs.nixlore.dev>
In-Reply-To: <435224.rc2322091762@nixpkgs.nixlore.dev>
References: <435224@nixpkgs.nixlore.dev> <435224.rc2322091762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435224#discussion_r2322102118
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/av/default.nix b/pkgs/development/python-modules/av/default.nix
> @@ -38,6 +44,12 @@ buildPythonPackage rec {
>  
>    buildInputs = [ ffmpeg-headless ];
>  
> +  env = {

Opened https://github.com/NixOS/nixpkgs/pull/440158.
