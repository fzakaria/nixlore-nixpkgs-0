From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec-blocklist-import: init at 3.7.1
Date: Mon, 02 Feb 2026 16:06:10 +0000
Message-ID: <486054.rc2755094836@nixpkgs.nixlore.dev>
In-Reply-To: <486054.patch.a5e0eedf0cc3@nixpkgs.nixlore.dev>
References: <486054@nixpkgs.nixlore.dev> <486054.patch.a5e0eedf0cc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486054#discussion_r2755094836
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crowdsec-blocklist-import/package.nix b/pkgs/by-name/cr/crowdsec-blocklist-import/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    gnugrep
> +    gawk
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp import.sh $out/bin/crowdsec-blocklist-import
> +    chmod +x $out/bin/crowdsec-blocklist-import

```suggestion
    install --no-target-directory -D import.sh $out/bin/crowdsec-blocklist-import
```
