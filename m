From: "Masrepus" <Masrepus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ha-mcp: Make available as application and package
Date: Tue, 18 Aug 2026 13:51:51 +0000
Message-ID: <553924.rc3804680284@nixpkgs.nixlore.dev>
In-Reply-To: <553924.rc3804643558@nixpkgs.nixlore.dev>
References: <553924@nixpkgs.nixlore.dev> <553924.rc3804643558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553924#discussion_r3804680284
X-GitHub-Login: Masrepus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ha-mcp/default.nix b/pkgs/development/python-modules/ha-mcp/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  pydantic-monty,
> +  python-dotenv,
> +  truststore,
> +  tzdata,
> +  nix-update-script,
> +}:
> +
> +buildPythonPackage rec {

Ah, thanks for pointing this out, I didn't realize the implications `rec` would have!
