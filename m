From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] automatic-ripping-machine: init at 2.17.4
Date: Tue, 19 Aug 2025 11:50:02 +0000
Message-ID: <427952.rc2284999674@nixpkgs.nixlore.dev>
In-Reply-To: <427952.patch.ae9e4919d3d4@nixpkgs.nixlore.dev>
References: <427952@nixpkgs.nixlore.dev> <427952.patch.ae9e4919d3d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427952#discussion_r2284999674
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/automatic-ripping-machine/package.nix b/pkgs/by-name/au/automatic-ripping-machine/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    install -D -m644 setup/armui.service     "$out/lib/systemd/system/armui.service"
> +    # License
> +    install -D -m644 LICENSE "$out/share/licenses/${finalAttrs.pname}/LICENSE"
> +  '';
> +
> +  # ARM is a set of Python scripts, so ensure Python is available at runtime
> +  # (Dependencies will be provided via NixOS module using python with packages)
> +  buildInputs = [ ];

```suggestion
```

The python bit should be part of the packaging.
