From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] transmissionic: init at 1.8.0
Date: Wed, 29 Oct 2025 17:44:28 +0000
Message-ID: <456785.rc2474383554@nixpkgs.nixlore.dev>
In-Reply-To: <456785.patch.9ae0bae5a214@nixpkgs.nixlore.dev>
References: <456785@nixpkgs.nixlore.dev> <456785.patch.9ae0bae5a214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456785#discussion_r2474383554
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/transmissionic/package.nix b/pkgs/by-name/tr/transmissionic/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "transmissionic";
> +  version = "v1.8.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "6c65726f79";
> +    repo = "Transmissionic";
> +    rev = version;

```suggestion
    tag = "v${finalAttrs.version}";
```
