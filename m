From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wooting-bg-service: init at 0.4.8
Date: Sun, 14 Jun 2026 11:13:57 +0000
Message-ID: <529138.rc3409440857@nixpkgs.nixlore.dev>
In-Reply-To: <529138.rc3409414112@nixpkgs.nixlore.dev>
References: <529138@nixpkgs.nixlore.dev> <529138.rc3409414112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529138#discussion_r3409440857
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wooting-bg-service/package.nix b/pkgs/by-name/wo/wooting-bg-service/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://api.wooting.io/public/bg-service/download-installer?target=${builtins.elemAt platform 1}&arch=${builtins.elemAt platform 0}&version=v${version}";
> +    hash = selectSystem {
> +      x86_64-linux = "sha256-syezhx3ME5wFxLba3W6+UdrPF0DfbxCd1u+6yXCr6zI=";
> +      # aarch64-linux = "";
> +
> +      x86_64-darwin = "";

yes i don't know how to build it for darwin and stuff
