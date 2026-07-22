From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spinshare: init at 3.32.1
Date: Wed, 22 Jul 2026 23:59:14 +0000
Message-ID: <544470.rc3634717534@nixpkgs.nixlore.dev>
In-Reply-To: <544470.rc3631231466@nixpkgs.nixlore.dev>
References: <544470@nixpkgs.nixlore.dev> <544470.rc3631231466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544470#discussion_r3634717534
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spinshare/package.nix b/pkgs/by-name/sp/spinshare/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  appimageContents = appimageTools.extract {
> +    inherit pname version src;
> +  };
> +in
> +(appimageTools.wrapType2 {
> +  inherit pname version src;
> +
> +  nativeBuildInputs = [ makeWrapper ];

`makeWrapper` and `makeBinaryWrapper` are largely the same its just that they accept different args. from the looks of the args you have added now it *should* work
