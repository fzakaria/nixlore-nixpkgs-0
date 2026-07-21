From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.cover_time_based: init at 4.7.2
Date: Tue, 21 Jul 2026 13:33:20 +0000
Message-ID: <543698.rc3622575007@nixpkgs.nixlore.dev>
In-Reply-To: <543698.patch.ffc0a728767c@nixpkgs.nixlore.dev>
References: <543698@nixpkgs.nixlore.dev> <543698.patch.ffc0a728767c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543698#discussion_r3622575007
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/cover_time_based/package.nix b/pkgs/servers/home-assistant/custom-components/cover_time_based/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nativeCheckInputs = [
> +    pytest-homeassistant-custom-component
> +    pytestCheckHook
> +  ];
> +
> +  disabledTestPaths = [
> +    "tests/test_bump_dev_script.py"
> +    "tests/test_release_script.py"

```suggestion
    # development scripts to create releases
    "tests/test_bump_dev_script.py"
    "tests/test_release_script.py"
```
