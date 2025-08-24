From: "ktechmidas" <ktechmidas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Sun, 24 Aug 2025 09:14:52 +0000
Message-ID: <436160.rc2296582166@nixpkgs.nixlore.dev>
In-Reply-To: <436160.rc2296560049@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev> <436160.rc2296560049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#discussion_r2296582166
X-GitHub-Login: ktechmidas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmgui/package.nix b/pkgs/by-name/nm/nmgui/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +      nmcli = self.buildPythonPackage rec {
> +        pname = "nmcli";
> +        version = "1.5.0";
> +
> +        src = fetchFromGitHub {
> +          owner = "ushiboy";
> +          repo = "nmcli";
> +          tag = "v1.5.0";

By this, you mean create a second package under development/python/python-modules/ and I can do this with one PR, right?
