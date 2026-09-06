From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Sun, 06 Sep 2026 20:49:56 +0000
Message-ID: <461159.rc3945229193@nixpkgs.nixlore.dev>
In-Reply-To: <461159.patch.3b5885212231@nixpkgs.nixlore.dev>
References: <461159@nixpkgs.nixlore.dev> <461159.patch.3b5885212231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461159#discussion_r3945229193
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/vpp.nix b/nixos/modules/services/networking/vpp.nix
> @@ -0,0 +1,428 @@
> [...]
> +        https://fd.io/docs/vpp/master/gettingstarted/running/index.html#huge-pages
> +
> +        Upstream VPP (but not this module) defaults to loading the `uio_pci_generic`
> +        driver, which works if you aren't sure and don't require a specific one.
> +
> +        If this is a false positive, you can silence this warning by setting the
> +        `services.vpp.silenceNoHugepages` option to true.
> +      '';

I would rather set a reasonable default.
