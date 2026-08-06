From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] home-assistant: 2026.7.4 -> 2026.8.0
Date: Thu, 06 Aug 2026 12:55:46 +0000
Message-ID: <549606.rc3728929407@nixpkgs.nixlore.dev>
In-Reply-To: <549606.patch.5da12fe83d51@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev> <549606.patch.5da12fe83d51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606#discussion_r3728929407
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nrf-ota/default.nix b/pkgs/development/python-modules/nrf-ota/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pythonImportsCheck = [
> +    "nrf_ota"
> +  ];
> +
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    description = "";

```suggestion
    description = "Python package for OTA updating the bootloader on nrf chips";
```
