From: "RobinMarchart" <RobinMarchart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyhaj: init at version 0.2.0
Date: Sun, 26 Apr 2026 19:49:37 +0000
Message-ID: <474820.rc3144063949@nixpkgs.nixlore.dev>
In-Reply-To: <474820.rc2651751721@nixpkgs.nixlore.dev>
References: <474820@nixpkgs.nixlore.dev> <474820.rc2651751721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474820#discussion_r3144063949
X-GitHub-Login: RobinMarchart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellyfin-tui-rs/package.nix b/pkgs/by-name/je/jellyfin-tui-rs/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +rustPlatform.buildRustPackage {
> +  pname = "jellyfin-tui-rs";
> +  version = "0.1.2";
> +  src = fetchFromGitHub {
> +    owner = "owo-uwu-nyaa";
> +    repo = "jellyfin-tui-rs";
> +    rev = "594fb385bbf2e245ce8f3650713219fa43772be2";

I switched it to `tag` and it seems to work.
