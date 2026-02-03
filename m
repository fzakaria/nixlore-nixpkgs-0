From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec-blocklist-import: init at 3.7.1
Date: Tue, 03 Feb 2026 00:04:49 +0000
Message-ID: <486054.rc2756528158@nixpkgs.nixlore.dev>
In-Reply-To: <486054.rc2754297082@nixpkgs.nixlore.dev>
References: <486054@nixpkgs.nixlore.dev> <486054.rc2754297082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486054#discussion_r2756528158
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crowdsec-blocklist-import/package.nix b/pkgs/by-name/cr/crowdsec-blocklist-import/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  };
> +
> +  runtimeDeps = [
> +    curl
> +    coreutils
> +    gnugrep
> +    gawk
> +  ];

Anyway for the moment this block isn't needed do to the module's path inclusion of `/run/current-system/sw/bin/`
