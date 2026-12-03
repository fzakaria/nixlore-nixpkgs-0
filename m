From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netboxPlugins.netbox-vcenter-server: init at 0.9.3
Date: Thu, 03 Dec 2026 21:13:57 +0000
Message-ID: <596159.rc4791580491@nixpkgs.nixlore.dev>
In-Reply-To: <596159.rc4773594802@nixpkgs.nixlore.dev>
References: <596159@nixpkgs.nixlore.dev> <596159.rc4773594802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596159#discussion_r4791580491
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

I usually post a screenshot of it, from the demo instance I tested it with, primarily to remember myself that I actually tested it and it's ready for merge
