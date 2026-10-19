From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] technitium-dns-server: 15.6.0 -> 15.6.2
Date: Mon, 19 Oct 2026 19:11:14 +0000
Message-ID: <575535.rc4317767758@nixpkgs.nixlore.dev>
In-Reply-To: <575535.patch.2d4d6ba854c6@nixpkgs.nixlore.dev>
References: <575535@nixpkgs.nixlore.dev> <575535.patch.2d4d6ba854c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575535#discussion_r4317767758
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/technitium-dns-server-library/package.nix b/pkgs/by-name/te/technitium-dns-server-library/package.nix
> @@ -6,15 +6,15 @@
> [...]
>    __structuredAttrs = true;
>  
>    src = fetchFromGitHub {
>      owner = "TechnitiumSoftware";
>      repo = "TechnitiumLibrary";
> -    tag = "dns-server-v${finalAttrs.version}";
> -    hash = "sha256-LKwUeQDqOzSstSTTPcxIMedH4xVClJ83eF6qz3KUlPI=";
> +    tag = "dns-server-${finalAttrs.version}";

r-ryantm likely would not have been able to bump this due to the tag change, so it was indeed needed :+1:
