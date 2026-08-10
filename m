From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.psptool: init at 3.7
Date: Mon, 10 Aug 2026 18:11:14 +0000
Message-ID: <505730.rc3752144746@nixpkgs.nixlore.dev>
In-Reply-To: <505730.patch.6b41dc3b1da9@nixpkgs.nixlore.dev>
References: <505730@nixpkgs.nixlore.dev> <505730.patch.6b41dc3b1da9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505730#discussion_r3752144746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psptool/default.nix b/pkgs/development/python-modules/psptool/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    # the integration test require ROM files from a private submodule
> +    "tests/integration"
> +  ];
> +
> +  meta = {
> +    description = "PSPTool is a tool for dealing with AMD binary blobs";
> +    homepage = "https://github.com/PSPReverse/PSPTool";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Plus;
```
