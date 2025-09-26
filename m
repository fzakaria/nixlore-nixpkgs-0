From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgsql-tools: init at 2.1.0
Date: Fri, 26 Sep 2025 12:45:29 +0000
Message-ID: <446268.rc2382314754@nixpkgs.nixlore.dev>
In-Reply-To: <446268.rc2382016835@nixpkgs.nixlore.dev>
References: <446268@nixpkgs.nixlore.dev> <446268.rc2382016835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446268#discussion_r2382314754
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pg/pgsql-tools/package.nix b/pkgs/by-name/pg/pgsql-tools/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    install -Dm755 ossdbtoolsservice_main $out/lib/pgsql-tools/ossdbtoolsservice_main
> +    cp -r _internal $out/lib/pgsql-tools/
> +
> +    makeWrapper $out/lib/pgsql-tools/ossdbtoolsservice_main $out/bin/ossdbtoolsservice_main \
> +      --prefix LD_LIBRARY_PATH : "${
> +        lib.makeLibraryPath [
> +          libxcrypt
> +          stdenv.cc.cc.lib

Hi,

Thank you for your review.
Good to know.

Best Regards
