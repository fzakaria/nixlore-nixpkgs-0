From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ansel: fix compilation, remove libsoup_2_4 and make improvements
Date: Mon, 18 Aug 2025 16:14:57 +0000
Message-ID: <432089.rc2282855557@nixpkgs.nixlore.dev>
In-Reply-To: <432089.rc2281541653@nixpkgs.nixlore.dev>
References: <432089@nixpkgs.nixlore.dev> <432089.rc2281541653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432089#discussion_r2282855557
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/java/saxon/default.nix b/pkgs/development/libraries/java/saxon/default.nix
> @@ -53,6 +53,7 @@ let
>            mkdir -p $out/bin
>            makeWrapper ${lib.getExe jre} $out/bin/${mainProgram} \
>              --add-flags "-jar $out/share/java/${jar'}.jar"
> +          ln -s $out/bin/${mainProgram} $out/bin/${mainProgram}-xslt

thank you
