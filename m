From: "stupidcomputer" <stupidcomputer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyairtable: init at 3.1.1
Date: Thu, 24 Jul 2025 01:20:11 +0000
Message-ID: <427230.rc2227073343@nixpkgs.nixlore.dev>
In-Reply-To: <427230.rc2221215566@nixpkgs.nixlore.dev>
References: <427230@nixpkgs.nixlore.dev> <427230.rc2221215566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427230#discussion_r2227073343
X-GitHub-Login: stupidcomputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyairtable/default.nix b/pkgs/development/python-modules/pyairtable/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  pythonImportsCheck = [ "pyairtable" ];
> +
> +  meta = {
> +    description = "Python API Client for Airtable";
> +    homepage = "https://pyairtable.readthedocs.io/";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ stupidcomputer ];

Your suggestions have been incorporated in the latest revision `90a5b28`.
