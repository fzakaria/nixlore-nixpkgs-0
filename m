From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctagdrc: init at 0.1.1
Date: Tue, 07 Oct 2025 09:21:41 +0000
Message-ID: <443017.rc2409977404@nixpkgs.nixlore.dev>
In-Reply-To: <443017.rc2405676728@nixpkgs.nixlore.dev>
References: <443017@nixpkgs.nixlore.dev> <443017.rc2405676728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443017#discussion_r2409977404
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ct/ctagdrc/package.nix b/pkgs/by-name/ct/ctagdrc/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ];
> +
> +  buildInputs = [

> PS: How did you find out the ones that the output depends on?

I used https://github.com/utdemir/nix-tree
Perhaps the libraries were found as transitive dependencies.
