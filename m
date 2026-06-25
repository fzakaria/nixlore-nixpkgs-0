From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] licenses: add `Reticulum License`
Date: Thu, 25 Jun 2026 10:12:42 +0000
Message-ID: <535222.rc3473576104@nixpkgs.nixlore.dev>
In-Reply-To: <535222.patch.ba44c4a4befd@nixpkgs.nixlore.dev>
References: <535222@nixpkgs.nixlore.dev> <535222.patch.ba44c4a4befd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535222#discussion_r3473576104
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
> @@ -1323,6 +1323,11 @@ lib.mapAttrs mkLicense (
>        fullName = "Qwt exception 1.0";
>      };
>  
> +    reticulum = {
> +      fullName = "Reticulum License";
> +      url = "https://reticulum.network/license";

Places restrictions on use, and therefore must be marked:

```nix
      free = false;
```
