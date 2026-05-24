From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.ziglang: init at 0.16.0, python3Packages.scrapli: init at 2.0.0-rc.7, python3Packages.scrapli-netconf: init at 2026.01.12, python3Packages.dimi: init at 1.5.0, netboxPlugins.netbox-validity: init at 3.5.0
Date: Sun, 24 May 2026 23:35:32 +0000
Message-ID: <523812.rc3295516420@nixpkgs.nixlore.dev>
In-Reply-To: <523812.patch.785bece302c1@nixpkgs.nixlore.dev>
References: <523812@nixpkgs.nixlore.dev> <523812.patch.785bece302c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523812#discussion_r3295516420
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-validity/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-validity/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  ttp,
> +  xmltodict,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "netbox-validity";
> +  version = "3.5.0";
> +  pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```

`__structuredAttrs = true` is now required for all derivation.
