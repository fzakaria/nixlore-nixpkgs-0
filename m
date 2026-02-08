From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] balatro-mod-manager: init at 0.4.0
Date: Sun, 08 Feb 2026 02:21:38 +0000
Message-ID: <488158.rc2778393219@nixpkgs.nixlore.dev>
In-Reply-To: <488158.patch.4fba5ba083c9@nixpkgs.nixlore.dev>
References: <488158@nixpkgs.nixlore.dev> <488158.patch.4fba5ba083c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488158#discussion_r2778393219
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/balatro-mod-manager/package.nix b/pkgs/by-name/ba/balatro-mod-manager/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "balatro-mod-manager";
> +      exec = "balatro-mod-manager";
> +      icon = "balatro-mod-manager";
> +      desktopName = "Balatro Mod Manager";
> +      genericName = "Game Mod Manager";

```suggestion
      genericName = "Balatro Mod Manager";
```
In this case, the generic name also needs to mention Balatro, as this mod manager isn't related to any other games. This attribute is for when an application has a completely unrelated name, like the example below:

https://github.com/NixOS/nixpkgs/blob/1b541aa91a83222e79b231020eace56a4d921161/pkgs/development/tools/alloy/default.nix#L26-L27
