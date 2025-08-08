From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] munbyn-itpp941-cups: init
Date: Fri, 08 Aug 2025 04:08:05 +0000
Message-ID: <431890.rc2261888106@nixpkgs.nixlore.dev>
In-Reply-To: <431890.patch.7a0ead4b94ec@nixpkgs.nixlore.dev>
References: <431890@nixpkgs.nixlore.dev> <431890.patch.7a0ead4b94ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431890#discussion_r2261888106
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/munbyn-itpp941-cups/package.nix b/pkgs/by-name/mu/munbyn-itpp941-cups/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    cp Munbyn_Driver_Ubuntu/Munbyn/PPDs/Munbyn_Label_Printer.ppd $out/share/cups/model
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "CUPS Linux drivers for MUNBYN ITPP941 Label Printer (203 DPI version)";
> +    downloadPage = "https://munbyn.com/products/thermal-shipping-label-printer";

duplicate this link as `homepage` as well, so it can be rendered in nixos-search
