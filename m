From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: 1.6.0 -> 1.6.1
Date: Sun, 16 Aug 2026 15:30:30 +0000
Message-ID: <553230.rc3792104639@nixpkgs.nixlore.dev>
In-Reply-To: <553230.rc3792045780@nixpkgs.nixlore.dev>
References: <553230@nixpkgs.nixlore.dev> <553230.rc3792045780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553230#discussion_r3792104639
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/m1/m1n1/package.nix b/pkgs/by-name/m1/m1n1/package.nix
> @@ -31,21 +31,21 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "AsahiLinux";
>      repo = "m1n1";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-yYXB2DhLcLqxaqwP5mII+j2PMIoXdZ35bpx/d0WSZA8=";
> +    hash = "sha256-cuiwhl7VbsT2X7dLxWet2gQ0EOeTlAyWNM9++0C4d/k=";
>      fetchSubmodules = true;

Good point, I don't think so. Removed the `fetchSubmodules = true;` and updated the hash.
