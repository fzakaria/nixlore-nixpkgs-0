From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] contact: init at 1.3.16
Date: Mon, 21 Jul 2025 03:38:35 +0000
Message-ID: <427048.rc2218125431@nixpkgs.nixlore.dev>
In-Reply-To: <427048.patch.a271356a4a7b@nixpkgs.nixlore.dev>
References: <427048@nixpkgs.nixlore.dev> <427048.patch.a271356a4a7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427048#discussion_r2218125431
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/contact/package.nix b/pkgs/by-name/co/contact/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  dependencies = [ python3Packages.meshtastic ];
> +
> +  build-system = [ python3Packages.poetry-core ];
> +
> +  meta = {
> +    homepage = "https://github.com/pdxlocations/contact";
> +    description = "A Console UI for Meshtastic";

```suggestion
    description = "Console UI for Meshtastic";
```
