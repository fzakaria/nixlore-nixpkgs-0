From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.aotriton: 0.11.1b -> 0.12b (fix rocm torch builds)
Date: Mon, 28 Sep 2026 12:45:25 +0000
Message-ID: <562330.rc4122284075@nixpkgs.nixlore.dev>
In-Reply-To: <562330.rc4121882845@nixpkgs.nixlore.dev>
References: <562330@nixpkgs.nixlore.dev> <562330.rc4121882845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562330#discussion_r4122284075
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
> @@ -1,5 +1,5 @@
>  {
> -  stdenv,
> +  gcc15Stdenv,

would need to be rocm only, like this it'll swap macos off clang / swap cuda torch too

taking a look to see what's up with needing to pin
