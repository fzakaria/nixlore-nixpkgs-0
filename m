From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpdPackages.mod_auth_openidc: init at 2.4.20.4
Date: Tue, 10 Nov 2026 05:38:45 +0000
Message-ID: <538500.rc4521502933@nixpkgs.nixlore.dev>
In-Reply-To: <538500.rc4449339332@nixpkgs.nixlore.dev>
References: <538500@nixpkgs.nixlore.dev> <538500.rc4449339332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538500#discussion_r4521502933
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_auth_openidc/default.nix b/pkgs/servers/http/apache-modules/mod_auth_openidc/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    cp src/.libs/mod_auth_openidc.so $out/modules
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/OpenIDC/mod_auth_openidc";
> +    description = "OpenID authentication and authorization module for Apache";
> +    license = lib.licenses.asl20;
> +  };

The changelog is still missing.
