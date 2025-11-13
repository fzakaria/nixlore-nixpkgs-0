From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: 1.54.0 -> 1.56.1
Date: Thu, 13 Nov 2025 18:00:12 +0000
Message-ID: <460313.rc2524422248@nixpkgs.nixlore.dev>
In-Reply-To: <460313.rc2522158404@nixpkgs.nixlore.dev>
References: <460313@nixpkgs.nixlore.dev> <460313.rc2522158404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460313#discussion_r2524422248
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/firefox.nix b/pkgs/development/web/playwright/firefox.nix
> @@ -17,8 +17,8 @@ let
>        }.zip";
>        hash =
>          {
> -          x86_64-linux = "sha256-j7gOuXMyftNQencgfpk8Y4ED2LuT7TAa30IPyzmir48=";
> -          aarch64-linux = "sha256-deIUGKBrp56TsDr61cbNbRRSRcVpSoa6pdmMk4oB/Eg=";
> +          x86_64-linux = "sha256-hGlG7Snw/YVgXDHWXK24Ci87JxpENEfhpve7fu+ol1E=";

I did both Linux and macOS. Sometimes what happens is simply that someone will update the artifact without changing the name or version. I don't know if that's what happened here or I just did something wrong somehow.
