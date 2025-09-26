From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] session-desktop: build from source
Date: Fri, 26 Sep 2025 16:22:17 +0000
Message-ID: <445474.rc2382876934@nixpkgs.nixlore.dev>
In-Reply-To: <445474.patch.42363e5193eb@nixpkgs.nixlore.dev>
References: <445474@nixpkgs.nixlore.dev> <445474.patch.42363e5193eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445474#discussion_r2382876934
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/session-desktop/package.nix b/pkgs/by-name/se/session-desktop/package.nix
> @@ -1,67 +1,412 @@
> [...]
> +      cp sqlite3.h sqlite3.c sqlite3ext.h shell.c $out
> +
> +      runHook postInstall
> +    '';
> +
> +    meta = {
> +      homepage = "https://github.com/signalapp/sqlcipher";
> +      license = lib.licenses.free; # https://github.com/signalapp/sqlcipher/blob/master/LICENSE.md

```suggestion
      license = lib.licenses.bsd3;
```
