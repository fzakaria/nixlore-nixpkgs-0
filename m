From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.verified-extraction: init at 1.0.0
Date: Wed, 25 Mar 2026 14:04:24 +0000
Message-ID: <503111.rc2988470625@nixpkgs.nixlore.dev>
In-Reply-To: <503111.patch.370fd8006ca8@nixpkgs.nixlore.dev>
References: <503111@nixpkgs.nixlore.dev> <503111.patch.370fd8006ca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503111#discussion_r2988470625
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/verified-extraction/default.nix b/pkgs/development/coq-modules/verified-extraction/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +        metarocq-erasure-plugin.version
> +      ]
> +      [
> +        (case "9.1" "1.5.1-9.1" "1.0.0-9.1")
> +      ]
> +      null;
> +  release = {
> +    "1.0.0-9.1".sha256 = "sha256-0eKpchQtnPI12rcsb9+qN1pdNX9KY8VryZP0oqHuYeU=";

```suggestion
    "1.0.0-9.1".hash = "sha256-0eKpchQtnPI12rcsb9+qN1pdNX9KY8VryZP0oqHuYeU=";
```
