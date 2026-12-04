From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netboxPlugins.netbox-spatial-lens: init at 0.7.0
Date: Fri, 04 Dec 2026 02:40:01 +0000
Message-ID: <596161.rc4794473298@nixpkgs.nixlore.dev>
In-Reply-To: <596161.rc4773596898@nixpkgs.nixlore.dev>
References: <596161@nixpkgs.nixlore.dev> <596161.rc4773596898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596161#discussion_r4794473298
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-spatial-lens/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-spatial-lens/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  python,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "netbox-spatial-lens";
> +  version = "0.7.0";
> +
> +  pyproject = true;

ohno, this fails the eval 
```evaluation warning: Explicitly setting `__structuredAttrs = true;` for Python package python3.14-netbox-spatial-lens-0.7.0 is redundant```
