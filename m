From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yrba: init at 2.4.0
Date: Fri, 08 May 2026 18:30:11 +0000
Message-ID: <518130.rc3210608752@nixpkgs.nixlore.dev>
In-Reply-To: <518130.patch.a68970f7f4dd@nixpkgs.nixlore.dev>
References: <518130@nixpkgs.nixlore.dev> <518130.patch.a68970f7f4dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518130#discussion_r3210608752
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yr/yrba/package.nix b/pkgs/by-name/yr/yrba/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +      openssl
> +  ];
> +  PKG_CONFIG_PATH = "${openssl.dev}/lib/pkgconfig";
> +  meta = {
> +    description = "Incremental remote backups made easy!";
> +    homepage = "https://github.com/lilith-roth/yrba";
> +    changelog = "https://github.com/lilith-roth/yrba/releases/tag/v${version}";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Only;
```
https://github.com/lilith-roth/yrba/blob/38ee76d0e96fdc7fda37e7aa12fafd7a2846c13d/Cargo.toml#L10
