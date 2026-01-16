From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mole-cleaner: init at 1.21.0
Date: Fri, 16 Jan 2026 04:21:01 +0000
Message-ID: <480523.rc2696845242@nixpkgs.nixlore.dev>
In-Reply-To: <480523.patch.2783179290cf@nixpkgs.nixlore.dev>
References: <480523@nixpkgs.nixlore.dev> <480523.patch.2783179290cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480523#discussion_r2696845242
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mole-cleaner/package.nix b/pkgs/by-name/mo/mole-cleaner/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "A CLI tool for cleaning and optimizing macOS";
> +    homepage = "https://github.com/tw93/Mole";
> +    changelog = "https://github.com/tw93/Mole/releases/tag/V${version}";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];

need a maintainer
