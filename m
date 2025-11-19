From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add ProjT Launcher
Date: Wed, 19 Nov 2025 18:39:37 +0000
Message-ID: <463237.rc2543154947@nixpkgs.nixlore.dev>
In-Reply-To: <463237.r3484172279@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev> <463237.r3484172279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237#discussion_r2543154947
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projtlauncher/package.nix b/pkgs/by-name/pr/projtlauncher/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +  projtlauncher = projtlauncher-unwrapped.override { inherit msaClientID gamemodeSupport; };
> +in
> +
> +symlinkJoin {
> +  pname = "projtlauncher";
> +  inherit (projtlauncher) version;
> +
> +  paths = [ projtlauncher ];

```suggestion
  paths = [ projtlauncher' ];
```
