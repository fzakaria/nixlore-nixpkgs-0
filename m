From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-hll2310d: init at 4.0.0-1
Date: Mon, 11 May 2026 04:33:22 +0000
Message-ID: <484341.rc3216372299@nixpkgs.nixlore.dev>
In-Reply-To: <484341.patch.15206a877d5d@nixpkgs.nixlore.dev>
References: <484341@nixpkgs.nixlore.dev> <484341.patch.15206a877d5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484341#discussion_r3216372299
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-brother-hll2310d/package.nix b/pkgs/by-name/cu/cups-brother-hll2310d/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +    which
> +  ];
> +in
> +
> +stdenv.mkDerivation rec {
> +  pname = "cups-brother-hll2310d";
> +  version = "4.0.0-1";
> +

```suggestion
  strictDeps = true;
  __structuredAttrs = true;
```
The next time CI runs you'll also see a new requirement to include these; you can set them with the rest of those changes.
