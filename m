From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamma-launcher: init at 2.5
Date: Sun, 03 Aug 2025 02:58:49 +0000
Message-ID: <430510.rc2249499806@nixpkgs.nixlore.dev>
In-Reply-To: <430510.patch.f8acacb9ad37@nixpkgs.nixlore.dev>
References: <430510@nixpkgs.nixlore.dev> <430510.patch.f8acacb9ad37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430510#discussion_r2249499806
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gamma-launcher/package.nix b/pkgs/by-name/ga/gamma-launcher/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  makeWrapperArgs = [ "--set UNRAR_LIB_PATH ${unrar}/lib/libunrar.so" ];
> +
> +  meta = with lib; {
> +    description = "Python cli to download S.T.A.L.K.E.R. GAMMA";
> +    homepage = "https://github.com/Mord3rca/gamma-launcher";
> +    license = licenses.gpl3;

https://github.com/Mord3rca/gamma-launcher/blob/0519ad92714dff167ae04c9af252961f3010a2ed/LICENSE#L639-L640
```suggestion
    license = licenses.gpl3Plus;
```
