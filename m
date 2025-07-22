From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyairtable: init at 3.1.1
Date: Tue, 22 Jul 2025 05:27:48 +0000
Message-ID: <427230.rc2221221167@nixpkgs.nixlore.dev>
In-Reply-To: <427230.rc2221215566@nixpkgs.nixlore.dev>
References: <427230@nixpkgs.nixlore.dev> <427230.rc2221215566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427230#discussion_r2221221167
X-GitHub-Login: acid-bong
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

Also, `meta.changelog` is gotta be helpful:
```nix
changelog = "https://pyairtable.readthedocs.io/en/${version}/changelog.html";
```
