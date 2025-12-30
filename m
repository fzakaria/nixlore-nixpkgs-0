From: "RhydianJenkins" <RhydianJenkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tableplus: add linux support
Date: Tue, 30 Dec 2025 22:59:09 +0000
Message-ID: <459230.rc2654199780@nixpkgs.nixlore.dev>
In-Reply-To: <459230.rc2650985574@nixpkgs.nixlore.dev>
References: <459230@nixpkgs.nixlore.dev> <459230.rc2650985574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459230#discussion_r2654199780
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

Unfortunately, web archive [doesn't seem to have archived the .deb file](https://web.archive.org/web/*/https://deb.tableplus.com/debian/24/pool/main/t/tableplus/*).

Looking at the [AUR comments](https://aur.archlinux.org/packages/tableplus) on the package this instability seems to be an issue over there. Thankfully it doesn't get updated **_very_** often...

Any alternative suggestions here?
