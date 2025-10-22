From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nylon-wg: init
Date: Wed, 22 Oct 2025 20:33:43 +0000
Message-ID: <454600.rc2453288789@nixpkgs.nixlore.dev>
In-Reply-To: <454600.patch.d9f0a664843a@nixpkgs.nixlore.dev>
References: <454600@nixpkgs.nixlore.dev> <454600.patch.d9f0a664843a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454600#discussion_r2453288789
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ny/nylon-wg/package.nix b/pkgs/by-name/ny/nylon-wg/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +            --replace-fail "/sbin/ifconfig" "${darwin.network_cmds}/bin/ifconfig"
> +      ''
> +    );
> +  vendorHash = "sha256-az1Qf01x7Mx7lFdp1zNNCELXQf+7/uWMTKGxSK+TRGE=";
> +
> +  meta = {
> +    homepage = "https://github.com/encodeous/nylon";
> +    description = "Resilient Overlay Network built from WireGuard, designed to be performant, secure, reliable, and most importantly, easy to use";

nit:
```suggestion
    description = "Resilient Overlay Network built from WireGuard";
```
