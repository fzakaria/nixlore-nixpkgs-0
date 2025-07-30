From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wahay: init at 0.2
Date: Wed, 30 Jul 2025 19:15:54 +0000
Message-ID: <429517.rc2243643531@nixpkgs.nixlore.dev>
In-Reply-To: <429517.rc2242082889@nixpkgs.nixlore.dev>
References: <429517@nixpkgs.nixlore.dev> <429517.rc2242082889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429517#discussion_r2243643531
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wahay/package.nix b/pkgs/by-name/wa/wahay/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  checkFlags = [
> +    "-skip=ConfigSuite.Test_CreateTempDir_createsTempFileInWahayDirectory"
> +  ];
> +
> +  doCheck = false;
> +  doInstallCheck = true;
> +
> +  meta = src.meta // {

To be honest, I just copied this from another package I was referencing, and was curious to see how it worked. I don't have a preference.
