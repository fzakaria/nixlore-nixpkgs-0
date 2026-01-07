From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gephgui-wry: init at 5.4.1
Date: Wed, 07 Jan 2026 08:12:35 +0000
Message-ID: <471304.rc2667461146@nixpkgs.nixlore.dev>
In-Reply-To: <471304.patch.bd69ab7156ca@nixpkgs.nixlore.dev>
References: <471304@nixpkgs.nixlore.dev> <471304.patch.bd69ab7156ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471304#discussion_r2667461146
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gephgui-wry/package.nix b/pkgs/by-name/ge/gephgui-wry/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +    '';
> +
> +    meta = {
> +      description = "Change proxy auto-config settings of operation system";
> +      homepage = "https://github.com/getlantern/pac-cmd";
> +      license = lib.licenses.asl20;
> +      mainProgram = "pac";
> +      platforms = lib.platforms.all;

This is redundant I believe.

```suggestion
```
