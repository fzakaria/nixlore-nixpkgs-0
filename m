From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cruise: init at 1.1.0
Date: Tue, 07 Oct 2025 03:52:29 +0000
Message-ID: <449342.rc2409269290@nixpkgs.nixlore.dev>
In-Reply-To: <449342.patch.5aabe8117721@nixpkgs.nixlore.dev>
References: <449342@nixpkgs.nixlore.dev> <449342.patch.5aabe8117721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449342#discussion_r2409269290
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cruise/package.nix b/pkgs/by-name/cr/cruise/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +    install -Dm755 cruise -t $out/bin
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A powerful TUI for managing Docker containers, images, volumes, networks, and more";

```suggestion
    description = "TUI for managing Docker containers, images, volumes, networks, and more";
```
