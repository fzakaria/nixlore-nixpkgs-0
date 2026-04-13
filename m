From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wsjtx: 2.7.0 -> 3.0.0
Date: Mon, 13 Apr 2026 09:43:41 +0000
Message-ID: <507145.rc3072123237@nixpkgs.nixlore.dev>
In-Reply-To: <507145.patch.4bc2b4b300a7@nixpkgs.nixlore.dev>
References: <507145@nixpkgs.nixlore.dev> <507145.patch.4bc2b4b300a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507145#discussion_r3072123237
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/wsjtx/package.nix b/pkgs/by-name/ws/wsjtx/package.nix
> @@ -20,12 +21,13 @@
> [...]
> -  version = "2.7.0";
> +  version = "3.0.0";
>  
> -  src = fetchgit {
> -    url = "https://git.code.sf.net/p/wsjt/wsjtx";
> -    rev = "wsjtx-${finalAttrs.version}";
> -    hash = "sha256-AAPZTJUhz3x/28B9rk2uwFs1bkcEvaj+hOzAjpsFALQ=";
> +  src = fetchFromGitHub {

At long last
