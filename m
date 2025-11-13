From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: 1.54.0 -> 1.56.1
Date: Thu, 13 Nov 2025 08:04:36 +0000
Message-ID: <460313.rc2522162882@nixpkgs.nixlore.dev>
In-Reply-To: <460313.patch.45e0a68ef8b9@nixpkgs.nixlore.dev>
References: <460313@nixpkgs.nixlore.dev> <460313.patch.45e0a68ef8b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460313#discussion_r2522162882
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/webkit.nix b/pkgs/development/web/playwright/webkit.nix
> @@ -137,8 +137,8 @@ let
>        stripRoot = false;
>        hash =
>          {
> -          x86_64-linux = "sha256-OSVHFGdcQrzmhLPdXF61tKmip/6/D+uaQgSBBQiOIZI=";
> -          aarch64-linux = "sha256-b8XwVMCwSbujyqgkJKIPAVNX83Qmmsthprr2x9XSb10=";
> +          x86_64-linux = "sha256-FndRfpPsBh+x15MIL2ybhxG1QskpvHLmIa7RhSw6GBQ=";

```suggestion
          x86_64-linux = "sha256-giXoY2uPjwLzc6sbADI+g/qLgE/O+FJbQok7xNNrsaQ=";
```
