From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rewaita: init at 1.0.1
Date: Sun, 03 Aug 2025 12:38:56 +0000
Message-ID: <430435.rc2249958723@nixpkgs.nixlore.dev>
In-Reply-To: <430435.patch.642de91793cf@nixpkgs.nixlore.dev>
References: <430435@nixpkgs.nixlore.dev> <430435.patch.642de91793cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430435#discussion_r2249958723
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rewaita/package.nix b/pkgs/by-name/re/rewaita/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    wrapGAppsHook4
> +    glib
> +    desktop-file-utils
> +    appstream-glib
> +    blueprint-compiler
> +  ];
> +
> +  pythonPath = with python3Packages; [

```suggestion
  dependencies = with python3Packages; [
```
