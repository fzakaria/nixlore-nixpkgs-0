From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geode-cli: init at 3.9.0
Date: Mon, 08 Dec 2025 01:30:19 +0000
Message-ID: <467688.rc2596796221@nixpkgs.nixlore.dev>
In-Reply-To: <467688.patch.544eec70d500@nixpkgs.nixlore.dev>
References: <467688@nixpkgs.nixlore.dev> <467688.patch.544eec70d500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467688#discussion_r2596796221
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geode-cli/package.nix b/pkgs/by-name/ge/geode-cli/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Command-line utilities for working with geode";
> +    homepage = "https://github.com/geode-sdk/cli";
> +    changelog = "https://github.com/geode-sdk/cli/releases/tag/v${version}";
> +    license = lib.licenses.boost;
> +    platforms = lib.platforms.all;

```suggestion
```
`buildRustPackage` sets this automatically:
https://github.com/NixOS/nixpkgs/blob/80bf5a9a6776cef2275fbb8bde7015b742233ba7/pkgs/build-support/rust/build-rust-package/default.nix#L175-L179
