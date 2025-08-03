From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nucleus: init at 1
Date: Sun, 03 Aug 2025 12:39:28 +0000
Message-ID: <430432.rc2249958888@nixpkgs.nixlore.dev>
In-Reply-To: <430432.patch.eaa197d9eb71@nixpkgs.nixlore.dev>
References: <430432@nixpkgs.nixlore.dev> <430432.patch.eaa197d9eb71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430432#discussion_r2249958888
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nucleus/package.nix b/pkgs/by-name/nu/nucleus/package.nix
> @@ -0,0 +1,65 @@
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
