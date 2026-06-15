From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] createrepo-rs: init at 0.1.9
Date: Mon, 15 Jun 2026 14:12:09 +0000
Message-ID: <531948.rc3414117359@nixpkgs.nixlore.dev>
In-Reply-To: <531948.patch.c3a4593f546c@nixpkgs.nixlore.dev>
References: <531948@nixpkgs.nixlore.dev> <531948.patch.c3a4593f546c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531948#discussion_r3414117359
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/createrepo-rs/package.nix b/pkgs/by-name/cr/createrepo-rs/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "createrepo-rs";
> +  version = "0.1.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "jamesarch";
> +    repo = "createrepo_rs";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
