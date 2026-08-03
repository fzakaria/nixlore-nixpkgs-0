From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.e2b: 1.5.1 -> 2.35.0, python3Packages.e2b-code-interpreter: 1.5.1 -> 2.9.0
Date: Mon, 03 Aug 2026 21:15:28 +0000
Message-ID: <546306.rc3707733182@nixpkgs.nixlore.dev>
In-Reply-To: <546306.patch.e1cdbc74caab@nixpkgs.nixlore.dev>
References: <546306@nixpkgs.nixlore.dev> <546306.patch.e1cdbc74caab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546306#discussion_r3707733182
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqwest/default.nix b/pkgs/development/python-modules/pyqwest/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Modern, high-performance HTTP client for Python built on reqwest";
> +    homepage = "https://github.com/curioswitch/pyqwest";
> +    changelog = "https://github.com/curioswitch/pyqwest/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];

same
