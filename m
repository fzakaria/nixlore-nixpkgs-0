From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peerbanhelper: init at 9.2.3, add nixos module
Date: Wed, 31 Dec 2025 08:10:24 +0000
Message-ID: <471934.rc2654987045@nixpkgs.nixlore.dev>
In-Reply-To: <471934.patch.e17ab30da57e@nixpkgs.nixlore.dev>
References: <471934@nixpkgs.nixlore.dev> <471934.patch.e17ab30da57e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471934#discussion_r2654987045
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/peerbanhelper.nix b/nixos/modules/services/networking/peerbanhelper.nix
> @@ -0,0 +1,162 @@
> [...]
> +        PBH_NOGUI = "true";
> +        JDK_JAVA_OPTIONS = lib.concatStringsSep " " (
> +          [ "-Djna.tmpdir=/run/peerbanhelper/jna" ] ++ cfg.jvmOptions
> +        );
> +      }
> +      // cfg.environment;
> +
> +      serviceConfig = {

 Should `dataDir` and `logsDir` be adapted here?
