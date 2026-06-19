From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-toplike: init at 0.6.2-unstable-2026-06-08
Date: Fri, 19 Jun 2026 19:52:45 +0000
Message-ID: <533250.rc3444343009@nixpkgs.nixlore.dev>
In-Reply-To: <533250.patch.384819a2fe67@nixpkgs.nixlore.dev>
References: <533250@nixpkgs.nixlore.dev> <533250.patch.384819a2fe67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533250#discussion_r3444343009
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt-toplike/package.nix b/pkgs/by-name/tt/tt-toplike/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +
> +  meta = {
> +    description = "Real-time hardware monitoring for Tenstorrent silicon";
> +    homepage = "https://github.com/tenstorrent/tt-toplike";
> +    license = lib.licenses.asl20;
> +    maintainers = [ lib.maintainers."mert-kurttutan" ];
> +    mainProgram = builtins.head frontendBinaries;
> +    platforms = [ "x86_64-linux" ];

```suggestion
    platforms = lib.platforms.linux;
```
