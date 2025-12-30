From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tableplus: add linux support
Date: Tue, 30 Dec 2025 23:23:13 +0000
Message-ID: <459230.rc2654294365@nixpkgs.nixlore.dev>
In-Reply-To: <459230.rc2650985574@nixpkgs.nixlore.dev>
References: <459230@nixpkgs.nixlore.dev> <459230.rc2650985574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459230#discussion_r2654294365
X-GitHub-Login: gepbird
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

> Unfortunately, web archive [doesn't seem to have archived the .deb file](https://web.archive.org/web/*/https://deb.tableplus.com/debian/24/pool/main/t/tableplus/*).

You can do it yourself, it only takes a few minutes, no payment or registration required.
On the 'Web' menu you can input a URL, click on 'Save', 'SAVE PAGE' and you get a URL that should be stable. (Well, at least more stable than upstreams who only keep the latest version or change previous versions. Once I encountered it breaking hashes and it had some bad downtimes a few months ago due to DDoS I think.)

Here's the URL it generated: https://web.archive.org/web/20251230232124/https://deb.tableplus.com/debian/22/pool/main/t/tableplus/tableplus_0.1.284_amd64.deb
