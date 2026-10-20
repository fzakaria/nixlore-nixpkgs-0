From: "AWildLeon" <AWildLeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] technitium-dns-server: 15.6.0 -> 15.6.2
Date: Tue, 20 Oct 2026 08:37:24 +0000
Message-ID: <575535.rc4323048251@nixpkgs.nixlore.dev>
In-Reply-To: <575535.rc4317767758@nixpkgs.nixlore.dev>
References: <575535@nixpkgs.nixlore.dev> <575535.rc4317767758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575535#discussion_r4323048251
X-GitHub-Login: AWildLeon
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

Oh yeah, I did not notice.
