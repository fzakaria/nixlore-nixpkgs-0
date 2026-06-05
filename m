From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytak: init at 7.3.10, python3Packages.aiscot: init at 7.1.3, python3Packages.aircot: init at 4.0.2, python3Packages.adsbcot: init at 9.0.1
Date: Fri, 05 Jun 2026 13:53:33 +0000
Message-ID: <525346.rc3363100993@nixpkgs.nixlore.dev>
In-Reply-To: <525346.patch.ddabbe15e75c@nixpkgs.nixlore.dev>
References: <525346@nixpkgs.nixlore.dev> <525346.patch.ddabbe15e75c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525346#discussion_r3363100993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adsbcot/default.nix b/pkgs/development/python-modules/adsbcot/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-asyncio
> +  ];
> +
> +  disabledTests = [
> +    "test_adsb_to_cot_xml"
> +    "test_adsb_to_cot_with_known_craft"

This is missing a comment with a reason why the tests are disabled.
