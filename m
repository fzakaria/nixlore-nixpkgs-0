From: "jtliang24" <jtliang24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] artix-games-launcher: init at 2.20
Date: Wed, 01 Oct 2025 01:49:38 +0000
Message-ID: <437315.rc2393270521@nixpkgs.nixlore.dev>
In-Reply-To: <437315.rc2393049847@nixpkgs.nixlore.dev>
References: <437315@nixpkgs.nixlore.dev> <437315.rc2393049847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437315#discussion_r2393270521
X-GitHub-Login: jtliang24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/artix-games-launcher/package.nix b/pkgs/by-name/ar/artix-games-launcher/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  appimageContents = appimageTools.extract {
> +    inherit pname version src;
> +  };
> +in
> +appimageTools.wrapType2 {
> +  inherit pname version src;
> +
> +  meta = {

Thanks for the notes! I have made the two changes as requested!
