From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] netbox_4_6: init at 4.6.8
Date: Tue, 28 Jul 2026 15:57:38 +0000
Message-ID: <530025.rc3667147970@nixpkgs.nixlore.dev>
In-Reply-To: <530025.patch.bf1777e48ecf@nixpkgs.nixlore.dev>
References: <530025@nixpkgs.nixlore.dev> <530025.patch.bf1777e48ecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530025#discussion_r3667147970
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbox_4_6/package.nix b/pkgs/by-name/ne/netbox_4_6/package.nix
> @@ -0,0 +1,150 @@
> [...]
> +    homepage = "https://github.com/netbox-community/netbox";
> +    changelog = "https://github.com/netbox-community/netbox/blob/${finalAttrs.src.tag}/docs/release-notes/version-${lib.versions.majorMinor finalAttrs.version}.md";
> +    description = "IP address management (IPAM) and data center infrastructure management (DCIM) tool";
> +    mainProgram = "netbox";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [
> +      minijackson
> +      raitobezarius

```suggestion
```

He removed himself from netbox maintenance.
