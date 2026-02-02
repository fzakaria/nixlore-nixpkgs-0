From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] py3dtiles: init at 12.0.0
Date: Mon, 02 Feb 2026 14:16:37 +0000
Message-ID: <485301.rc2754565081@nixpkgs.nixlore.dev>
In-Reply-To: <485301.patch.987248f56a46@nixpkgs.nixlore.dev>
References: <485301@nixpkgs.nixlore.dev> <485301.patch.987248f56a46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485301#discussion_r2754565081
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py3dtiles/default.nix b/pkgs/development/python-modules/py3dtiles/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +    changelog = "https://py3dtiles.org/main/changelog.html";
> +    description = "Python module to manage 3DTiles format";
> +    downloadPage = "https://gitlab.com/py3dtiles/py3dtiles";
> +    homepage = "https://py3dtiles.org";
> +    license = lib.licenses.asl20;
> +    mainProgram = "py3dtiles";
> +    maintainers = with lib.maintainers; [ phanirithvij ];
> +    teams = with lib.teams; [ ngi ];

It is geospatial software.

```suggestion
    teams = with lib.teams; [ geospatial ngi ];
```
