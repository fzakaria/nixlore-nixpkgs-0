From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netboxPlugins.netbox-vcenter-server: init at 0.9.3
Date: Wed, 02 Dec 2026 17:51:16 +0000
Message-ID: <596159.rc4773594802@nixpkgs.nixlore.dev>
In-Reply-To: <596159.patch.044cdeaada1f@nixpkgs.nixlore.dev>
References: <596159@nixpkgs.nixlore.dev> <596159.patch.044cdeaada1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596159#discussion_r4773594802
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-vcenter-server/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-vcenter-server/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  python,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "netbox-vcenter-server";
> +  version = "0.9.3";
> +
> +  pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
