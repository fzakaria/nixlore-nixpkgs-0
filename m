From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collectl: init at 4.3.20.1
Date: Fri, 15 Aug 2025 00:19:04 +0000
Message-ID: <433364.rc2277990630@nixpkgs.nixlore.dev>
In-Reply-To: <433364.patch.3f4a4648bd10@nixpkgs.nixlore.dev>
References: <433364@nixpkgs.nixlore.dev> <433364.patch.3f4a4648bd10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433364#discussion_r2277990630
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/collectl/package.nix b/pkgs/by-name/co/collectl/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +    // (mkTools xterm [ "resize" ])
> +    // {
> +      # Single-tool packages
> +      ssh = getExe openssh;
> +      dmidecode = getExe' dmidecode "dmidecode";
> +
> +      # Dummy tools for unavailable packages
> +      rpm = "${coreutils}/bin/false"; # rpm not available in Nix, use dummy

RPM is available. See `pkgs.rpm`
