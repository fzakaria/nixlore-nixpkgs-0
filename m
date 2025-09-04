From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.av: 14.1.0 -> 15.1.0
Date: Thu, 04 Sep 2025 13:09:44 +0000
Message-ID: <435224.rc2322091762@nixpkgs.nixlore.dev>
In-Reply-To: <435224.patch.17dde350e9fa@nixpkgs.nixlore.dev>
References: <435224@nixpkgs.nixlore.dev> <435224.patch.17dde350e9fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435224#discussion_r2322091762
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/av/default.nix b/pkgs/development/python-modules/av/default.nix
> @@ -38,6 +44,12 @@ buildPythonPackage rec {
>  
>    buildInputs = [ ffmpeg-headless ];
>  
> +  env = {

Actually they dropped this recently https://github.com/PyAV-Org/PyAV/commit/2186a380ef7d7b0dcc3427d0208f31edccc821ea
