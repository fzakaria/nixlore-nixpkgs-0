From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.streamingjson: init at 0.0.5
Date: Sat, 08 Nov 2025 17:31:16 +0000
Message-ID: <459699.rc2507034134@nixpkgs.nixlore.dev>
In-Reply-To: <459699.patch.efabfaf55b30@nixpkgs.nixlore.dev>
References: <459699@nixpkgs.nixlore.dev> <459699.patch.efabfaf55b30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459699#discussion_r2507034134
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/streamingjson/default.nix b/pkgs/development/python-modules/streamingjson/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Streamlined, user-friendly JSON streaming preprocessor";
> +    homepage = "https://pypi.org/project/streamingjson/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ethanthoma ];
> +  };
> +}

and needs a nixfmt polish
