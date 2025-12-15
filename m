From: "JacoMalan1" <JacoMalan1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigenwallet: 3.5.1 -> 3.6.1
Date: Mon, 15 Dec 2025 06:41:10 +0000
Message-ID: <470685.rc2618161311@nixpkgs.nixlore.dev>
In-Reply-To: <470685.patch.c421cc0e67ef@nixpkgs.nixlore.dev>
References: <470685@nixpkgs.nixlore.dev> <470685.patch.c421cc0e67ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470685#discussion_r2618161311
X-GitHub-Login: JacoMalan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eigenwallet/package.nix b/pkgs/by-name/ei/eigenwallet/package.nix
> @@ -12,11 +12,11 @@
> [...]
>    pname = "eigenwallet";
> -  version = "3.5.1";
> +  version = "3.5.3";
>  
>    src = fetchurl {
>      url = "https://github.com/eigenwallet/core/releases/download/${finalAttrs.version}/eigenwallet_${finalAttrs.version}_amd64.deb";
> -    hash = "sha256-+0eZWEqVkJW54ADTC2Ay6cGHqcqRBpxOYJkN5Unil0A=";
> +    hash = "sha256-klOUXl3im6auV0X9WCDayHHpcsnJPiAevILu4Mjp994=";

```suggestion
    hash = "sha256-3JS1oFCyImXOI0iD5yMqCKjzSSuDcrfxtGWDbSDOhZ0=";
```
