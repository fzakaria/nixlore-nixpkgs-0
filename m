From: "julian-hoch" <julian-hoch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xscreenruler: init at 1.0.2
Date: Fri, 22 Aug 2025 13:52:30 +0000
Message-ID: <435874.rc2293800829@nixpkgs.nixlore.dev>
In-Reply-To: <435874.rc2293692647@nixpkgs.nixlore.dev>
References: <435874@nixpkgs.nixlore.dev> <435874.rc2293692647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435874#discussion_r2293800829
X-GitHub-Login: julian-hoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xs/xscreenruler/package.nix b/pkgs/by-name/xs/xscreenruler/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "xscreenruler";
> +  version = "1.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "julian-hoch";
> +    repo = "xscreenruler";
> +    rev = "v${version}";

Done
