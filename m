From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprq: init at 2.4
Date: Fri, 26 Sep 2025 21:32:29 +0000
Message-ID: <445748.rc2383535994@nixpkgs.nixlore.dev>
In-Reply-To: <445748.patch.fdb325008080@nixpkgs.nixlore.dev>
References: <445748@nixpkgs.nixlore.dev> <445748.patch.fdb325008080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445748#discussion_r2383535994
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jp/jprq/package.nix b/pkgs/by-name/jp/jprq/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/cli $out/bin/jprq
> +  '';
> +
> +  meta = {
> +    description = "join public router. quickly.";

```suggestion
    description = "join public router. quickly";
```
