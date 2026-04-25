From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] veila: init at 0.4.0
Date: Sat, 25 Apr 2026 09:01:40 +0000
Message-ID: <511803.rc3141737251@nixpkgs.nixlore.dev>
In-Reply-To: <511803.patch.a4290796278c@nixpkgs.nixlore.dev>
References: <511803@nixpkgs.nixlore.dev> <511803.patch.a4290796278c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511803#discussion_r3141737251
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veila/package.nix b/pkgs/by-name/ve/veila/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "Screen locker for Wayland compositors";
> +    homepage = "https://naurissteins.com/veila";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ naurissteins ];
> +    platforms = platforms.linux;

```suggestion
    license = lib.licenses.gpl3Plus;
    maintainers = with lib.maintainers; [ naurissteins ];
    platforms = lib.platforms.linux;
```
