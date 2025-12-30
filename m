From: "RhydianJenkins" <RhydianJenkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tableplus: add linux support
Date: Tue, 30 Dec 2025 23:04:08 +0000
Message-ID: <459230.rc2654226354@nixpkgs.nixlore.dev>
In-Reply-To: <459230.rc2650985574@nixpkgs.nixlore.dev>
References: <459230@nixpkgs.nixlore.dev> <459230.rc2650985574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459230#discussion_r2654226354
X-GitHub-Login: RhydianJenkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tableplus/linux.nix b/pkgs/by-name/ta/tableplus/linux.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "tableplus";
> +  version = "0.1.284";
> +
> +  src = fetchurl {
> +    url = "https://deb.tableplus.com/debian/22/pool/main/t/tableplus/tableplus_${finalAttrs.version}_amd64.deb";
> +    hash = "sha256-AxIeSsIDVDvSrbNckaLwu/Lu/EqK+DO/yZKIPqKYD7Y=";

There seems to be an [appimage](https://tableplus.com/download/linux) on their official page that I could use instead if this is a non-starter :thinking:. 

Edit: it would be https://tableplus.com/release/linux/x64/TablePlus-x64.AppImage
