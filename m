From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitbeaker-cli: migrate from nodePackages
Date: Wed, 29 Oct 2025 16:25:10 +0000
Message-ID: <456762.rc2474176413@nixpkgs.nixlore.dev>
In-Reply-To: <456762.rc2474096693@nixpkgs.nixlore.dev>
References: <456762@nixpkgs.nixlore.dev> <456762.rc2474096693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456762#discussion_r2474176413
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitbeaker-cli/package.nix b/pkgs/by-name/gi/gitbeaker-cli/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +    mkdir $out/
> +    tar xvf packages/cli/gb-cli.tgz -C $out/
> +
> +    runHook postInstall
> +  '';
> +
> +  # postFixup = ''

Was doing some experimentation and forgot to resolve it. Fixed.
