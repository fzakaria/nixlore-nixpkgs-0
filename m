From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Mon, 16 Feb 2026 15:00:16 +0000
Message-ID: <461159.rc2812845382@nixpkgs.nixlore.dev>
In-Reply-To: <461159.patch.3b5885212231@nixpkgs.nixlore.dev>
References: <461159@nixpkgs.nixlore.dev> <461159.patch.3b5885212231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461159#discussion_r2812845382
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/vpp.nix b/nixos/modules/services/networking/vpp.nix
> @@ -0,0 +1,427 @@
> [...]
> +        Configuration for VPP, see <https://fd.io/docs/vpp/master/configuration/reference.html> for details.
> +        Nix value declared here will be translated directly to the config format VPP uses.
> +
> +        **NOTE**: VPP requires hugepages and a loaded PCI driver to work, users are expected to configure this
> +        themselves. See the
> +        [upstream documentation on hugepages](https://fd.io/docs/vpp/master/gettingstarted/running/index.html#huge-pages),
> +        upstream VPP (but not this module!) also defaults to loading the `uio_pci_generic` driver if you don't
> +        require a specific one.

```suggestion
        ::: {.note}
        VPP requires hugepages and a loaded PCI driver to work, users are expected to configure this
        themselves. See the
        [upstream documentation on hugepages](https://fd.io/docs/vpp/master/gettingstarted/running/index.html#huge-pages),
        upstream VPP (but not this module!) also defaults to loading the `uio_pci_generic` driver if you don't
        require a specific one.
        :::
```
