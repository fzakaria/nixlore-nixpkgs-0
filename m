From: "TwoUnderscorez" <TwoUnderscorez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mfcj4540dw driver
Date: Sat, 05 Sep 2026 15:19:47 +0000
Message-ID: <483119.rc3941058597@nixpkgs.nixlore.dev>
In-Reply-To: <483119.rc3940932878@nixpkgs.nixlore.dev>
References: <483119@nixpkgs.nixlore.dev> <483119.rc3940932878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483119#discussion_r3941058597
X-GitHub-Login: TwoUnderscorez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfcj4540dw/package.nix b/pkgs/by-name/mf/mfcj4540dw/package.nix
> @@ -0,0 +1,164 @@
> [...]
> +    ln -s $out/${driverLpDir}/brprintconf_${driverModel} $out/bin/brprintconf_${driverModel}
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Brother MFC-J4540DW driver";
> +    downloadPage = "https://www.brother.com.au/en/support/mfc-j4540dw/downloads";

Works fine for me.
Perhaps this is a regional model and they don't want to show you the page or something? (I admit this is far fetched).
Either way, the download link in the derivation works, otherwise the package wouldn't build.

https://github.com/user-attachments/assets/6ad50918-d7c0-46f9-91d5-23e827aa3400
