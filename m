From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gearboy: init at 3.8.2
Date: Sat, 11 Apr 2026 15:19:18 +0000
Message-ID: <508995.rc3068201827@nixpkgs.nixlore.dev>
In-Reply-To: <508995.patch.9935cd2442bf@nixpkgs.nixlore.dev>
References: <508995@nixpkgs.nixlore.dev> <508995.patch.9935cd2442bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508995#discussion_r3068201827
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gearboy/package.nix b/pkgs/by-name/ge/gearboy/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Game Boy/Game Boy Color/Super Game Boy emulator, debugger and embedded MCP server for macOS, Windows, Linux, BSD and RetroArch.";

```suggestion
    description = "Game Boy/Game Boy Color/Super Game Boy emulator, debugger and embedded MCP server for macOS, Windows, Linux, BSD and RetroArch";
```
