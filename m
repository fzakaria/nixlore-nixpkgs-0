From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshp: init at v1.1.3
Date: Wed, 08 Oct 2025 00:14:12 +0000
Message-ID: <440151.rc2412218811@nixpkgs.nixlore.dev>
In-Reply-To: <440151.patch.9e6100da4881@nixpkgs.nixlore.dev>
References: <440151@nixpkgs.nixlore.dev> <440151.patch.9e6100da4881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440151#discussion_r2412218811
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sshp/package.nix b/pkgs/by-name/ss/sshp/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "bahamas10";
> +    repo = "sshp";
> +    rev = version;
> +    hash = "sha256-E7nt+t1CS51YG16371LEPtQxHTJ54Ak+r0LP0erC9Mk=";
> +  };
> +

```suggestion

  strictDeps = true;

```
Non-blocking, but this is a nice to have
