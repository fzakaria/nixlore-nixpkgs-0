From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadlock-mod-manager: init at 0.10.1
Date: Thu, 30 Oct 2025 00:20:54 +0000
Message-ID: <456702.rc2476057772@nixpkgs.nixlore.dev>
In-Reply-To: <456702@nixpkgs.nixlore.dev>
References: <456702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456702#discussion_r2476057772
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deadlock-modmanager/package.nix b/pkgs/by-name/de/deadlock-modmanager/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +  desktopItems = [
> +    (makeDesktopItem {
> +      desktopName = "Deadlock Mod Manager";
> +      name = "Deadlock Mod Manager";
> +      exec = "${pname} %u";
> +      terminal = false;
> +      type = "Application";
> +      icon = pname;

```suggestion
      exec = "deadlock-modmanager %u";
      terminal = false;
      type = "Application";
      icon = "deadlock-modmanager";
```
