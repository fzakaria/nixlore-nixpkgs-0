From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add hoymiles-wifi & ha-hoymiles-wifi packages
Date: Sat, 02 May 2026 00:14:06 +0000
Message-ID: <474630.rc3175654781@nixpkgs.nixlore.dev>
In-Reply-To: <474630.patch.3722b9248112@nixpkgs.nixlore.dev>
References: <474630@nixpkgs.nixlore.dev> <474630.patch.3722b9248112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474630#discussion_r3175654781
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hoymiles-wifi/default.nix b/pkgs/development/python-modules/hoymiles-wifi/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +
> +  doCheck = false; # no tests
> +
> +  pythonImportsCheck = [ "hoymiles_wifi" ];
> +
> +  meta = {
> +    changelog = "https://github.com/suaveolent/hoymiles-wifi/releases/tag/${src.rev}";

```suggestion
    changelog = "https://github.com/suaveolent/hoymiles-wifi/releases/tag/${src.tag}";
```
