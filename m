From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sidequest: 0.10.33 -> 0.10.42
Date: Fri, 26 Sep 2025 08:23:32 +0000
Message-ID: <446266.rc2381343684@nixpkgs.nixlore.dev>
In-Reply-To: <446266.rc2381262393@nixpkgs.nixlore.dev>
References: <446266@nixpkgs.nixlore.dev> <446266.rc2381262393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446266#discussion_r2381343684
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sidequest/package.nix b/pkgs/by-name/si/sidequest/package.nix
> @@ -26,100 +28,93 @@
> [...]
> +    nativeBuildInputs = [
> +      copyDesktopItems
> +      makeWrapper
> +    ];
> +
> +    desktopItems = [
> +      (makeDesktopItem {
> +        name = "sidequest";

The package name and the executable file are both lowercase. I think it's better to keep them consistent.
