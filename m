From: "ktechmidas" <ktechmidas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Wed, 27 Aug 2025 12:07:35 +0000
Message-ID: <436160.rc2303731074@nixpkgs.nixlore.dev>
In-Reply-To: <436160.rc2301618211@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev> <436160.rc2301618211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#discussion_r2303731074
X-GitHub-Login: ktechmidas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nmcli/default.nix b/pkgs/development/python-modules/nmcli/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Python library for interacting with NetworkManager CLI";
> +    homepage = "https://github.com/ushiboy/nmcli";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ktechmidas ];
> +    mainProgram = "nmcli";

Correct, this has been removed - my bad
