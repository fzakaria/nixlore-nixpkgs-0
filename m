From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] {gcc9,gcc10,gcc11,gcc12}: drop
Date: Tue, 19 Aug 2025 14:56:52 +0000
Message-ID: <435019.rc2285542127@nixpkgs.nixlore.dev>
In-Reply-To: <435019.patch.f3186c59589c@nixpkgs.nixlore.dev>
References: <435019@nixpkgs.nixlore.dev> <435019.patch.f3186c59589c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435019#discussion_r2285542127
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -17929,7 +17929,7 @@ self: super: with self; {
>        #
>        # We use the nixpkgs' default libstdc++ to stay compatible with other
>        # python modules
> -      stdenv = pkgs.stdenvAdapters.useLibsFrom stdenv pkgs.gcc12Stdenv;
> +      #stdenv = pkgs.stdenvAdapters.useLibsFrom stdenv pkgs.gcc12Stdenv;

What's the intent of commenting this out here?
