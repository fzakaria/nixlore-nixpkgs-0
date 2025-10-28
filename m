From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] styluslabs-write{,-bin}: update, add update script, and refactor
Date: Tue, 28 Oct 2025 22:38:36 +0000
Message-ID: <437318.rc2471246291@nixpkgs.nixlore.dev>
In-Reply-To: <437318.patch.c474db56e980@nixpkgs.nixlore.dev>
References: <437318@nixpkgs.nixlore.dev> <437318.patch.c474db56e980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437318#discussion_r2471246291
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/styluslabs-write-bin/package.nix b/pkgs/by-name/st/styluslabs-write-bin/package.nix
> @@ -1,80 +1,65 @@
> [...]
> -        $out/Write/Write
> -    '';
>  
> -  meta = with lib; {
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = {
>      homepage = "http://www.styluslabs.com/";

```suggestion
    homepage = "https://www.styluslabs.com/";
```
