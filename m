From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netboxPlugins.netbox-vcenter-server: init at 0.9.3
Date: Fri, 04 Dec 2026 02:33:18 +0000
Message-ID: <596159.rc4794425460@nixpkgs.nixlore.dev>
In-Reply-To: <596159.rc4773594802@nixpkgs.nixlore.dev>
References: <596159@nixpkgs.nixlore.dev> <596159.rc4773594802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596159#discussion_r4794425460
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

What if we introduced nixosTests for netboxPlugins? Seems to be doable, or do you think it doesn't make sense? :eyes: 
I tried writing one right now and it seems to be doing the job, I can include it in a separate commit, but it would definitely need some polishing so that it can be reused (by making it easy to copy/paste the common stuff) by other plugins.
