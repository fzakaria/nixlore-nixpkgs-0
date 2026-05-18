From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: 10.0.2 -> 10.0.3
Date: Mon, 18 May 2026 23:12:58 +0000
Message-ID: <521752.rc3262717226@nixpkgs.nixlore.dev>
In-Reply-To: <521752.patch.25dd50acb753@nixpkgs.nixlore.dev>
References: <521752@nixpkgs.nixlore.dev> <521752.patch.25dd50acb753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521752#discussion_r3262717226
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kicad/versions.nix b/pkgs/by-name/ki/kicad/versions.nix
> @@ -3,23 +3,23 @@
> [...]
>      kicadVersion = {
> -      version = "10.0.2";
> +      version = "10.0.3";
>        src = {
> -        rev = "94c02dfc4a778a094cd8ad7b1d2348a96f024123";
> -        sha256 = "0bk86javsfm1mwlksnv8p7pws5ii3zag6aah13gn5zlc31z295yh";
> +        rev = "146a4f2a7585c65bc580427a19b6fe2ec4a3f622";
> +        sha256 = "sha256-QymURH/eVMJ6lveqb8bPYqQHxFxfc8G7KMSELg6QqlE=";

```suggestion
        sha256 = "0ldaj072x16452xw2wszbk20g932rz36zappjrxc4m6ygx298aa3";
```
These hashes need to be in base32 form for consistency with the update script, or we can modernize these but rename these fields to hash. WDYT?
