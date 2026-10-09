From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweet: init at 6.0
Date: Fri, 09 Oct 2026 23:12:03 +0000
Message-ID: <571525.rc4235304211@nixpkgs.nixlore.dev>
In-Reply-To: <571525.patch.1a4b4d026ed0@nixpkgs.nixlore.dev>
References: <571525@nixpkgs.nixlore.dev> <571525.patch.1a4b4d026ed0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571525#discussion_r4235304211
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sweet/package.nix b/pkgs/by-name/sw/sweet/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    meta = with lib; {
> +      description = "Light and dark colorful Gtk3.20+ theme";
> +      homepage = "https://github.com/EliverLara/Sweet";
> +      license = licenses.gpl3Plus;
> +      maintainers = with maintainers; [
> +        d3vil0p3r
> +      ];
> +      platforms = platforms.linux;

```suggestion
    meta = {
      description = "Light and dark colorful Gtk3.20+ theme";
      homepage = "https://github.com/EliverLara/Sweet";
      license = lib.licenses.gpl3Plus;
      maintainers = with lib.maintainers; [
        d3vil0p3r
      ];
      platforms = lib.platforms.linux;
```
