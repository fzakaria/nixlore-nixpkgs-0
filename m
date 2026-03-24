From: "FelixLusseau" <FelixLusseau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdrive: init at 3.8.1.4
Date: Tue, 24 Mar 2026 21:13:49 +0000
Message-ID: <483592.rc2984304204@nixpkgs.nixlore.dev>
In-Reply-To: <483592.patch.3d9cd8079b05@nixpkgs.nixlore.dev>
References: <483592@nixpkgs.nixlore.dev> <483592.patch.3d9cd8079b05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483592#discussion_r2984304204
X-GitHub-Login: FelixLusseau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kd/kdrive/package.nix b/pkgs/by-name/kd/kdrive/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +      homepage = "https://www.infomaniak.com/kdrive";
> +      downloadPage = "https://www.infomaniak.com/en/apps/download-kdrive";
> +      changelog = "https://github.com/Infomaniak/desktop-kDrive/releases/tag/${version}";
> +      license = lib.licenses.gpl3Plus;
> +      maintainers = with lib.maintainers; [ JalilArfaoui ];
> +      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +      platforms = [ "x86_64-linux" ];
> +      mainProgram = "kDrive";

```suggestion
      mainProgram = "kdrive";
```
