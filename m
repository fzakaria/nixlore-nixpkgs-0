From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: split IDEs into separate nix files & reimplement update scripts
Date: Tue, 06 Jan 2026 21:00:03 +0000
Message-ID: <475183.rc2666275549@nixpkgs.nixlore.dev>
In-Reply-To: <475183.rc2666240712@nixpkgs.nixlore.dev>
References: <475183@nixpkgs.nixlore.dev> <475183.rc2666240712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475183#discussion_r2666275549
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/ides/aqua.nix b/pkgs/applications/editors/jetbrains/ides/aqua.nix
> @@ -0,0 +1,66 @@
> [...]
> +    };
> +    x86_64-darwin = {
> +      url = "https://download.jetbrains.com/aqua/aqua-2024.3.2.dmg";
> +      sha256 = "423d492e9849beb7edbbd1771650a04e8df9f469bf1789b41bc5878c84cee393";
> +    };
> +    aarch64-darwin = {
> +      url = "https://download.jetbrains.com/aqua/aqua-2024.3.2-aarch64.dmg";
> +      sha256 = "43974cdbbb71aaf5bfcfaf2cfd0e69e9920dda3973e64671936c1d52b267494d";

I missed this, since I just updated the other packages to test my changes at the same time. I guess it doesn't really matter since we'll remove these anyway.
