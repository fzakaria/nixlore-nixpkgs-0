From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cloudpickle: 3.1.2 -> 3.1.3
Date: Wed, 09 Dec 2026 15:14:26 +0000
Message-ID: <590487.rc4858752147@nixpkgs.nixlore.dev>
In-Reply-To: <590487.patch.32bb82f27e3c@nixpkgs.nixlore.dev>
References: <590487@nixpkgs.nixlore.dev> <590487.patch.32bb82f27e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590487#discussion_r4858752147
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209151426.wFOj3dPNc74Ji0U6RlE_bvNLMsWx-ikT3Cu0JuwMewo@z>

> diff --git a/pkgs/development/python-modules/cloudpickle/default.nix b/pkgs/development/python-modules/cloudpickle/default.nix
> @@ -7,40 +7,45 @@
> [...]
> -    # ModuleNotFoundError: No module named 'psutil'
> -    # (because _make_cwd_env() overwrites $PYTHONPATH)
> -    "tests/cloudpickle_test.py"
> -  ];
> -
>    meta = {
> -    changelog = "https://github.com/cloudpipe/cloudpickle/blob/${src.tag}/CHANGES.md";
> +    changelog = "https://github.com/cloudpipe/cloudpickle/blob/v${finalAttrs.src.tag}/CHANGES.md";

```suggestion
    changelog = "https://github.com/cloudpipe/cloudpickle/blob/${finalAttrs.src.rev}/CHANGES.md";
```
