From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] added nixpkg for the Brother DCP-T730DW printer.
Date: Mon, 03 Nov 2025 15:45:34 +0000
Message-ID: <450466.rc2486958679@nixpkgs.nixlore.dev>
In-Reply-To: <450466.patch.d7557d6903a6@nixpkgs.nixlore.dev>
References: <450466@nixpkgs.nixlore.dev> <450466.patch.d7557d6903a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450466#discussion_r2486958679
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-brother-dcpt730dw/package.nix b/pkgs/by-name/cu/cups-brother-dcpt730dw/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Brother DCP-T730DW printer driver";
> +    license = licenses.unfree;
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    maintainers = with maintainers; [ u2x1 ];

If the package won't be merged with the 725 driver, you should either put yourself as a maintainer here or confirm with @u2x1 they're okay with maintaining this as well
