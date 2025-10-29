From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadlock-mod-manager: init at 0.10.1
Date: Wed, 29 Oct 2025 12:25:08 +0000
Message-ID: <456702.rc2472802601@nixpkgs.nixlore.dev>
In-Reply-To: <456702.r3393050643@nixpkgs.nixlore.dev>
References: <456702@nixpkgs.nixlore.dev> <456702.r3393050643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456702#discussion_r2472802601
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deadlock-modmanager/package.nix b/pkgs/by-name/de/deadlock-modmanager/package.nix
> @@ -0,0 +1,181 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A mod manager for the Valve game Deadlock";
> +    homepage = "https://github.com/Stormix/deadlock-modmanager";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ mistyttm ];
> +    platforms = platforms.linux;

```suggestion
  meta = {
    description = "A mod manager for the Valve game Deadlock";
    homepage = "https://github.com/Stormix/deadlock-modmanager";
    license = lib.licenses.gpl3Plus;
    maintainers = with lib.maintainers; [ mistyttm ];
    platforms = lib.platforms.linux;
```

https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-2016454242
