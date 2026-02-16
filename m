From: "jmmv" <jmmv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ticket: init at 0.3.2
Date: Mon, 16 Feb 2026 22:32:10 +0000
Message-ID: <487500.rc2814247496@nixpkgs.nixlore.dev>
In-Reply-To: <487500.rc2814125990@nixpkgs.nixlore.dev>
References: <487500@nixpkgs.nixlore.dev> <487500.rc2814125990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487500#discussion_r2814247496
X-GitHub-Login: jmmv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/ticket/package.nix b/pkgs/by-name/ti/ticket/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "ticket";
> +  version = "0.3.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "wedow";
> +    repo = "ticket";
> +    rev = "v${version}";

Done, here in another place.
