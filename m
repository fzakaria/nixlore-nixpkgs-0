From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pybase91: init at 0.3.2
Date: Mon, 30 Mar 2026 22:52:56 +0000
Message-ID: <504526.rc3012578302@nixpkgs.nixlore.dev>
In-Reply-To: <504526.patch.201e2f3d10ab@nixpkgs.nixlore.dev>
References: <504526@nixpkgs.nixlore.dev> <504526.patch.201e2f3d10ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504526#discussion_r3012578302
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybase91/default.nix b/pkgs/development/python-modules/pybase91/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  pythonImportsCheck = [ "pybase91" ];
> +
> +  meta = {
> +    description = "basE91 Python extension (Rust/PyO3)";
> +    homepage = "https://github.com/douzebis/base91";
> +    changelog = "https://github.com/douzebis/base91/blob/v${version}/CHANGELOG.md";
> +    license = lib.licenses.mit;

Since you are the author of the project: you might interested to also add a LICENSE file in your repository, so that the license is made obvious at first glance to the project page (github can recognize them).
