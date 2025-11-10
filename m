From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filera: init at 0.4.6
Date: Mon, 10 Nov 2025 05:06:48 +0000
Message-ID: <458290.rc2508727860@nixpkgs.nixlore.dev>
In-Reply-To: <458290.patch.200f9c50d3e2@nixpkgs.nixlore.dev>
References: <458290@nixpkgs.nixlore.dev> <458290.patch.200f9c50d3e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458290#discussion_r2508727860
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filera/package.nix b/pkgs/by-name/fi/filera/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "filera";
> +  version = "0.4.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "joncorv";
> +    repo = "filera";
> +    tag = "filera-v${version}";

```suggestion
    tag = "filera-v${finalAttrs.version}";
```
