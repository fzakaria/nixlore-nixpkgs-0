From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caelestia-shell, caelestia-cli: init at 2.3.0
Date: Fri, 14 Aug 2026 16:19:34 +0000
Message-ID: <552624.rc3785466901@nixpkgs.nixlore.dev>
In-Reply-To: <552624.patch.3ae3aa0d37d0@nixpkgs.nixlore.dev>
References: <552624@nixpkgs.nixlore.dev> <552624.patch.3ae3aa0d37d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552624#discussion_r3785466901
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caelestia-shell/package.nix b/pkgs/by-name/ca/caelestia-shell/package.nix
> @@ -0,0 +1,215 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A fluid, morphing shell for your Linux desktop";
> +    homepage = "https://github.com/caelestia-dots/shell";
> +    license = licenses.gpl3Only;
> +    mainProgram = "caelestia-shell";
> +    maintainers = with maintainers; [ rachalaraj ];
> +    platforms = platforms.linux;

```suggestion
  meta = {
    description = "Fluid, morphing shell for your Linux desktop";
    homepage = "https://github.com/caelestia-dots/shell";
    license = lib.licenses.gpl3Only;
    mainProgram = "caelestia-shell";
    maintainers = with lib.maintainers; [ rachalaraj ];
    platforms = lib.platforms.linux;
```
