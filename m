From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browser-sync: init at 3.0.3
Date: Sat, 07 Feb 2026 11:01:01 +0000
Message-ID: <487195.rc2777423757@nixpkgs.nixlore.dev>
In-Reply-To: <487195.rc2774227815@nixpkgs.nixlore.dev>
References: <487195@nixpkgs.nixlore.dev> <487195.rc2774227815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487195#discussion_r2777423757
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/browser-sync/package.nix b/pkgs/by-name/br/browser-sync/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "browser-sync";
> +  version = "3.0.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "BrowserSync";
> +    repo = "browser-sync";
> +    rev = "v${version}";

Done.
