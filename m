From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trucky: init at 3.8.2
Date: Sat, 28 Mar 2026 17:53:10 +0000
Message-ID: <502236.rc3005110214@nixpkgs.nixlore.dev>
In-Reply-To: <502236.patch.ae708590e2ae@nixpkgs.nixlore.dev>
References: <502236@nixpkgs.nixlore.dev> <502236.patch.ae708590e2ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502236#discussion_r3005110214
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trucky/package.nix b/pkgs/by-name/tr/trucky/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +appimageTools.wrapType2 rec {
> +  inherit pname version src;
> +
> +  extraBwrapArgs = [ "--setenv QT_QPA_PLATFORM xcb" ];
> +
> +  extraInstallCommands =
> +    let
> +      contents = appimageTools.extract { inherit pname version src; };

We can move that to the let in above
