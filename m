From: "penalty1083" <penalty1083@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geph: 0.2.102 -> 0.3.10
Date: Thu, 08 Oct 2026 07:36:27 +0000
Message-ID: <563563.rc4216257599@nixpkgs.nixlore.dev>
In-Reply-To: <563563.rc4128452572@nixpkgs.nixlore.dev>
References: <563563@nixpkgs.nixlore.dev> <563563.rc4128452572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563563#discussion_r4216257599
X-GitHub-Login: penalty1083
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/geph.nix b/nixos/modules/services/networking/geph.nix
> @@ -40,7 +40,7 @@ in
>        serviceConfig = {
>          DynamicUser = true;
>          LoadCredential = "geph-config:${cfg.configFile}";
> -        ExecStart = "${lib.getExe cfg.package} --config %d/geph-config";
> +        ExecStart = "${lib.getBin cfg.package}/bin/geph5-client --config %d/geph-config";

Done
