From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wordfreq: 3.0.2 -> 3.2.0
Date: Mon, 20 Jul 2026 06:01:07 +0000
Message-ID: <542527.rc3612283206@nixpkgs.nixlore.dev>
In-Reply-To: <542527.rc3611730892@nixpkgs.nixlore.dev>
References: <542527@nixpkgs.nixlore.dev> <542527.rc3611730892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542527#discussion_r3612283206
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/locate/default.nix b/pkgs/development/python-modules/locate/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "locate" ];
> +
> +  meta = {
> +    description = "Locate files relative to the current Python script";
> +    homepage = "https://github.com/AutoActuary/locate";
> +    changelog = "https://github.com/AutoActuary/locate/releases/tag/${finalAttrs.version}";

Thank you!
