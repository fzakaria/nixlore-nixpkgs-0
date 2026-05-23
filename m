From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scx-loader: init scx-loader at 1.1.1
Date: Sat, 23 May 2026 09:37:17 +0000
Message-ID: <483360.rc3292533765@nixpkgs.nixlore.dev>
In-Reply-To: <483360.patch.4e61bbd7ff8f@nixpkgs.nixlore.dev>
References: <483360@nixpkgs.nixlore.dev> <483360.patch.4e61bbd7ff8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483360#discussion_r3292533765
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/scx/scx_loader.nix b/pkgs/os-specific/linux/scx/scx_loader.nix
> @@ -0,0 +1,42 @@
> [...]
> +    hash = "sha256-B66+Awt+q3GuriRSFWmGKh6GicQiPlpQMPlpwbItUrk=";
> +  };
> +
> +  postInstall = ''
> +    install -Dm444 services/org.scx.Loader.service -t $out/share/dbus-1/system-services/
> +    install -Dm444 configs/org.scx.Loader.conf -t $out/share/dbus-1/system.d/
> +    install -Dm444 configs/org.scx.Loader.xml -t $out/share/dbus-1/interfaces/
> +    install -Dm444 configs/org.scx.Loader.policy -t $out/share/polkit-1/actions/

Package per the official [README](https://github.com/sched-ext/scx-loader#2-build-from-source).
