From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netboxPlugins.netbox-vcenter-server: init at 0.9.3
Date: Thu, 03 Dec 2026 11:50:53 +0000
Message-ID: <596159.rc4784233212@nixpkgs.nixlore.dev>
In-Reply-To: <596159.rc4773594802@nixpkgs.nixlore.dev>
References: <596159@nixpkgs.nixlore.dev> <596159.rc4773594802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596159#discussion_r4784233212
X-GitHub-Login: 1000101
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

Yeah, I noticed that too (that plugins do build but don't work).
The plugins I am submitting are 1:1 code that I have running (and ofc working) in a live instance of the most recent netbox. Maybe I could add that to the PR description.
