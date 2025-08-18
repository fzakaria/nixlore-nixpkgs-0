From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ansel: fix compilation, remove libsoup_2_4 and make improvements
Date: Mon, 18 Aug 2025 10:20:19 +0000
Message-ID: <432089.rc2281972607@nixpkgs.nixlore.dev>
In-Reply-To: <432089.patch.2b10f117913a@nixpkgs.nixlore.dev>
References: <432089@nixpkgs.nixlore.dev> <432089.patch.2b10f117913a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432089#discussion_r2281972607
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/java/saxon/default.nix b/pkgs/development/libraries/java/saxon/default.nix
> @@ -53,6 +53,10 @@ let
>            mkdir -p $out/bin
>            makeWrapper ${lib.getExe jre} $out/bin/${mainProgram} \
>              --add-flags "-jar $out/share/java/${jar'}.jar"
> +
> +          # Other distributions like debian distribute is as saxon*-xslt,

is -> it/this?
