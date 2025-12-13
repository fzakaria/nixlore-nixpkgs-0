From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] android-ota-payload-extractor: init at 1.1
Date: Sat, 13 Dec 2025 19:45:42 +0000
Message-ID: <469601.rc2616493320@nixpkgs.nixlore.dev>
In-Reply-To: <469601.patch.6122c213bd11@nixpkgs.nixlore.dev>
References: <469601@nixpkgs.nixlore.dev> <469601.patch.6122c213bd11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469601#discussion_r2616493320
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/android-ota-payload-extractor/package.nix b/pkgs/by-name/an/android-ota-payload-extractor/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +buildGoModule (finallAttrs :{
> +  pname = "android-ota-payload-extractor";
> +  version = "1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "tobyxdd";
> +    repo = "android-ota-payload-extractor";
> +    rev = "v${finallAttrs.version}";

Use tag here
