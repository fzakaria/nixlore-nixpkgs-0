From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadlock-mod-manager: init at 0.10.1
Date: Thu, 13 Nov 2025 19:56:12 +0000
Message-ID: <456702.rc2524753130@nixpkgs.nixlore.dev>
In-Reply-To: <456702.r3461446528@nixpkgs.nixlore.dev>
References: <456702@nixpkgs.nixlore.dev> <456702.r3461446528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456702#discussion_r2524753130
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deadlock-modmanager/package.nix b/pkgs/by-name/de/deadlock-modmanager/package.nix
> @@ -0,0 +1,135 @@
> [...]
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Mod manager for the Valve game Deadlock";
> +    homepage = "https://github.com/Stormix/deadlock-modmanager";

```suggestion
    homepage = "https://github.com/deadlock-mod-manager/deadlock-mod-manager";
```
same as above
