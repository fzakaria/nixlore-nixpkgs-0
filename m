From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langchain-xai: disable failing test on aarch64-linux
Date: Sat, 19 Jul 2025 20:46:29 +0000
Message-ID: <426142.rc2217452335@nixpkgs.nixlore.dev>
In-Reply-To: <426142.rc2217419043@nixpkgs.nixlore.dev>
References: <426142@nixpkgs.nixlore.dev> <426142.rc2217419043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426142#discussion_r2217452335
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-xai/default.nix b/pkgs/development/python-modules/langchain-xai/default.nix
> @@ -1,5 +1,6 @@
>  {
>    lib,
> +  stdenv,

Per @winterqt "It doesn’t pull `stdenv` into the closure though, it’s just for evaluation purposes."
