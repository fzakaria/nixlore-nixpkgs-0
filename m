From: "FelixLusseau" <FelixLusseau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dcv: init at v0.3.1
Date: Fri, 23 Jan 2026 23:59:01 +0000
Message-ID: <483145.rc2723219797@nixpkgs.nixlore.dev>
In-Reply-To: <483145.rc2722935689@nixpkgs.nixlore.dev>
References: <483145@nixpkgs.nixlore.dev> <483145.rc2722935689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483145#discussion_r2723219797
X-GitHub-Login: FelixLusseau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dcv/package.nix b/pkgs/by-name/dc/dcv/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +buildGoModule rec {
> +  pname = "dcv";
> +  version = "v0.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "tokuhirom";
> +    repo = "dcv";
> +    rev = "${version}";

Thank you for the suggestions.

I replaced by `tag = "${finalAttrs.version}";` to successfuly build the package
