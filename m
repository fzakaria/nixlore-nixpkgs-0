From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pathplanner: init at 2026.1.2
Date: Mon, 25 May 2026 21:40:01 +0000
Message-ID: <499329.rc3300049638@nixpkgs.nixlore.dev>
In-Reply-To: <499329.patch.eecf7a5821cd@nixpkgs.nixlore.dev>
References: <499329@nixpkgs.nixlore.dev> <499329.patch.eecf7a5821cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499329#discussion_r3300049638
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pathplanner/package.nix b/pkgs/by-name/pa/pathplanner/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "FRC motion profile generator and path editor for robots";
> +    homepage = "https://github.com/mjansen4857/pathplanner";
> +    changelog = "https://github.com/mjansen4857/pathplanner/releases/tag/${finalAttrs.src.tag}";
> +    license = licenses.mit;
> +    platforms = platforms.linux;

```suggestion
  meta = {
    description = "FRC motion profile generator and path editor for robots";
    homepage = "https://github.com/mjansen4857/pathplanner";
    changelog = "https://github.com/mjansen4857/pathplanner/releases/tag/${finalAttrs.src.tag}";
    license = lib.licenses.mit;
    platforms = lib.platforms.linux;
```
