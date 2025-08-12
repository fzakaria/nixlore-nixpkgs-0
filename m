From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gamdl: init at 3.8.4
Date: Tue, 12 Aug 2025 03:42:52 +0000
Message-ID: <432872.rc2268503192@nixpkgs.nixlore.dev>
In-Reply-To: <432872.patch.9c63d3e05291@nixpkgs.nixlore.dev>
References: <432872@nixpkgs.nixlore.dev> <432872.patch.9c63d3e05291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432872#discussion_r2268503192
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gamdl/package.nix b/pkgs/by-name/ga/gamdl/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A command-line app for downloading Apple Music songs, music videos and post videos.";
> +    homepage = "https://github.com/glomatico/gamdl";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ bdim404 ];
> +    platforms = platforms.all;
> +  };

```suggestion
  meta = {
    description = "Command-line app for downloading Apple Music songs, music videos and post videos";
    homepage = "https://github.com/glomatico/gamdl";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ bdim404 ];
    platforms = lib.platforms.all;
  };
```
