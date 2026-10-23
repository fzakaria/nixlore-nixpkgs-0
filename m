From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-lpmd: init at 0.1.0-unstable-2026-09-16
Date: Fri, 23 Oct 2026 15:10:55 +0000
Message-ID: <506626.rc4361053259@nixpkgs.nixlore.dev>
In-Reply-To: <506626.rc4359354037@nixpkgs.nixlore.dev>
References: <506626@nixpkgs.nixlore.dev> <506626.rc4359354037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506626#discussion_r4361053259
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/intel-lpmd.nix b/nixos/modules/services/hardware/intel-lpmd.nix
> @@ -0,0 +1,128 @@
> [...]
> +      value.source = path;
> +    }) managedConfigFiles;
> +
> +    services.dbus.packages = [ cfg.package ];
> +
> +    systemd = {
> +      packages = [ cfg.package ];
> +      services.intel_lpmd.wantedBy = [ "multi-user.target" ];

ok, LGTM
