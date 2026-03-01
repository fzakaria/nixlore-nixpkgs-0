From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udpipe1: init at version 1.4.0
Date: Sun, 01 Mar 2026 04:16:10 +0000
Message-ID: <458819.rc2868392142@nixpkgs.nixlore.dev>
In-Reply-To: <458819.patch.3af88017de31@nixpkgs.nixlore.dev>
References: <458819@nixpkgs.nixlore.dev> <458819.patch.3af88017de31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458819#discussion_r2868392142
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udpipe1/package.nix b/pkgs/by-name/ud/udpipe1/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  pname = "udpipe1";
> +  version = "1.3.1";
> +
> +  src = fetchgit {
> +    url = "https://github.com/ufal/udpipe";
> +    rev = "da13c46cccc55fc0772ff221abbea3f798237115";
> +    sha256 = "NEqCXYeHmwPnEix+IyBn1zQnI1KtSIRe7s97bWBV4DQ=";
> +  };

Please use [fetchFromGithub](https://nixos.org/manual/nixpkgs/unstable/#fetchfromgithub)
