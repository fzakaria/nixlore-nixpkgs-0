From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] canaille: 0.0.74 -> 0.2.1
Date: Tue, 28 Oct 2025 12:55:41 +0000
Message-ID: <456442.rc2469477840@nixpkgs.nixlore.dev>
In-Reply-To: <456442.patch.af2b494b79a7@nixpkgs.nixlore.dev>
References: <456442@nixpkgs.nixlore.dev> <456442.patch.af2b494b79a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456442#discussion_r2469477840
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydanclick/default.nix b/pkgs/development/python-modules/pydanclick/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    # Still uses RaisesContext from pytest 7
> +    pytest7CheckHook
> +    pydantic-settings
> +  ];
> +
> +  disabledTests = [
> +    # Seems to require typing-extensions
> +    "test_complex_types_example_help"

Then why not provide typing-extensions?
