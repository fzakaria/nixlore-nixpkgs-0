From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] py3dtiles: init at 12.0.0
Date: Tue, 03 Feb 2026 08:04:39 +0000
Message-ID: <485301.rc2757756059@nixpkgs.nixlore.dev>
In-Reply-To: <485301.patch.987248f56a46@nixpkgs.nixlore.dev>
References: <485301@nixpkgs.nixlore.dev> <485301.patch.987248f56a46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485301#discussion_r2757756059
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py3dtiles/default.nix b/pkgs/development/python-modules/py3dtiles/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +      py3dtiles convert --out test1 ./tests/fixtures/simple.xyz
> +      py3dtiles convert --out test2 ./tests/fixtures/with_srs_3857.las
> +      py3dtiles convert tests/fixtures/simple.ply
> +      python ${testScript}
> +      runHook postInstallCheck
> +    '';
> +
> +  pythonRelaxDeps = [

Speaking as the original author, I think we should instead change the version range upstream... (Just a personal note, we can keep that now I guess)
