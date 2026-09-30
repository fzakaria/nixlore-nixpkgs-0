From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pywiim: init at 2.3.7; music-assistant: add pywiim to wiim provider; music-assistant: add tebriel as maintainer
Date: Wed, 30 Sep 2026 11:26:50 +0000
Message-ID: <564967.rc4144040708@nixpkgs.nixlore.dev>
In-Reply-To: <564967.patch.93fba70c6818@nixpkgs.nixlore.dev>
References: <564967@nixpkgs.nixlore.dev> <564967.patch.93fba70c6818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564967#discussion_r4144040708
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywiim/default.nix b/pkgs/development/python-modules/pywiim/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    pyyaml
> +  ]
> +  ++ finalAttrs.passthru.optional-dependencies.mcp;
> +
> +  pythonImportsCheck = [ "pywiim" ];
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/mjcumming/pywiim/blob/v${finalAttrs.version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/mjcumming/pywiim/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```
