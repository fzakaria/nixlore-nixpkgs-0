From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kirimoto: init at 4.6.3
Date: Mon, 09 Mar 2026 21:58:48 +0000
Message-ID: <494042.rc2908154107@nixpkgs.nixlore.dev>
In-Reply-To: <494042.patch.07c75570f2b8@nixpkgs.nixlore.dev>
References: <494042@nixpkgs.nixlore.dev> <494042.patch.07c75570f2b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494042#discussion_r2908154107
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kirimoto/package.nix b/pkgs/by-name/ki/kirimoto/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +      --replace-fail 'Exec=AppRun' 'Exec=${meta.mainProgram} --no-sandbox --ozone-platform=x11 --disable-gpu-sandbox --in-process-gpu'
> +  '';
> +
> +  meta = {
> +    description = "Open source Slicer for CAM, Laser and 3D-printer";
> +    homepage = "https://grid.space/";
> +    downloadPage = "https://grid.space/downloads.html";
> +    changelog = "https://grid.space/news";

```suggestion
    changelog = "https://github.com/GridSpace/grid-apps/releases/tag/${version}";
```
imo we should probably link the actual changelog of the verison
