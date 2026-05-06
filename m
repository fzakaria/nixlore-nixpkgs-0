From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newflasher: init at 59
Date: Wed, 06 May 2026 23:47:14 +0000
Message-ID: <499564.rc3198170767@nixpkgs.nixlore.dev>
In-Reply-To: <499564.patch.736d31356978@nixpkgs.nixlore.dev>
References: <499564@nixpkgs.nixlore.dev> <499564.patch.736d31356978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499564#discussion_r3198170767
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/newflasher/package.nix b/pkgs/by-name/ne/newflasher/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "newflasher";
> +  version = "59";
> +
> +  src = fetchFromGitHub {
> +    owner = "munjeni";
> +    repo = "newflasher";
> +    tag = "${finalAttrs.version}";

```suggestion
    tag = finalAttrs.version;
```
