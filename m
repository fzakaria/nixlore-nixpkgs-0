From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltspice: init at 24.1.10
Date: Tue, 28 Oct 2025 13:00:10 +0000
Message-ID: <453532.rc2469490562@nixpkgs.nixlore.dev>
In-Reply-To: <453532.patch.7942113f43d0@nixpkgs.nixlore.dev>
References: <453532@nixpkgs.nixlore.dev> <453532.patch.7942113f43d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453532#discussion_r2469490562
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lt/ltspice/package.nix b/pkgs/by-name/lt/ltspice/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  '';
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = finalAttrs.pname;
> +      desktopName = "LTspice";
> +      comment = finalAttrs.meta.description;
> +      exec = "${finalAttrs.meta.mainProgram} %f";
> +      icon = finalAttrs.pname;

```suggestion
      icon = "ltspice";
```
