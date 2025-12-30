From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tableplus: add linux support
Date: Tue, 30 Dec 2025 23:24:38 +0000
Message-ID: <459230.rc2654297211@nixpkgs.nixlore.dev>
In-Reply-To: <459230.rc2650985574@nixpkgs.nixlore.dev>
References: <459230@nixpkgs.nixlore.dev> <459230.rc2650985574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459230#discussion_r2654297211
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

> There seems to be an [appimage](https://tableplus.com/download/linux) on their official page that I could use instead if this is a non-starter 🤔.
> 
> Edit: it would be [tableplus.com/release/linux/x64/TablePlus-x64.AppImage](https://tableplus.com/release/linux/x64/TablePlus-x64.AppImage)

That could be better for easier updating (no need to create a snapshot on archive.org every time), but as you said updates are rare, so might be easier to keep the current deb file. I'll leave this choice to you.
