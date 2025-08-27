From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sisco.lv2: drop
Date: Wed, 27 Aug 2025 16:23:33 +0000
Message-ID: <436947.rc2304563284@nixpkgs.nixlore.dev>
In-Reply-To: <436947.patch.0d2ad193e62c@nixpkgs.nixlore.dev>
References: <436947@nixpkgs.nixlore.dev> <436947.patch.0d2ad193e62c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436947#discussion_r2304563284
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2105,6 +2105,7 @@ mapAliases {
>    silc_server = throw "'silc_server' has been removed because it is unmaintained"; # Added 2025-05-12
>    silc_client = throw "'silc_client' has been removed because it is unmaintained"; # Added 2025-05-12
>    siproxd = throw "'siproxd' has been removed as it was unmaintained and incompatible with newer libosip versions"; # Added 2025-05-18
> +  sisco.lv2 = throw "'sisco.lv2' has been removed at is was unmaintained and broken"; # Added 2025-08-26

```suggestion
  sisco.lv2 = throw "'sisco.lv2' has been removed as it was unmaintained and broken"; # Added 2025-08-26
```
typo?
