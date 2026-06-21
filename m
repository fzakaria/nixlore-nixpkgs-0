From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tack: init at 1.0.0; init module
Date: Sun, 21 Jun 2026 09:02:17 +0000
Message-ID: <533815.rc3448167247@nixpkgs.nixlore.dev>
In-Reply-To: <533815.patch.de643f257ba6@nixpkgs.nixlore.dev>
References: <533815@nixpkgs.nixlore.dev> <533815.patch.de643f257ba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533815#discussion_r3448167247
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tack/package.nix b/pkgs/by-name/ta/tack/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +in
> +rustPlatform.buildRustPackage {
> +  pname = "tack";
> +  version = "1.0.0";
> +  src = fetchFromGitHub {
> +    owner = "manic-systems";
> +    repo = "tack";
> +    rev = "a834318b7fe7371fce1eaf9c309caeadf57cf9af";

```suggestion
   tag = "v${finalAttrs.version}";
```

We seem to have a 1.0.0 tag, why not use it?
