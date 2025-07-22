From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] contact: init at 1.3.16
Date: Tue, 22 Jul 2025 01:13:53 +0000
Message-ID: <427048.rc2220726409@nixpkgs.nixlore.dev>
In-Reply-To: <427048.patch.a271356a4a7b@nixpkgs.nixlore.dev>
References: <427048@nixpkgs.nixlore.dev> <427048.patch.a271356a4a7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427048#discussion_r2220726409
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/contact/package.nix b/pkgs/by-name/co/contact/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  dependencies = [ python3Packages.meshtastic ];
> +
> +  build-system = [ python3Packages.poetry-core ];
> +
> +  meta = {
> +    homepage = "https://github.com/pdxlocations/contact";

```suggestion
    homepage = "https://github.com/pdxlocations/contact";
    changelog = "https://github.com/pdxlocations/contact/releases/tag/${src.tag}";
```
