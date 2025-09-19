From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librepods: 0.1.0-unstable-2025-12-07 -> 0.2.0-alpha.2, nixos/librepods: init
Date: Fri, 19 Sep 2025 12:10:30 +0000
Message-ID: <444137.rc2362687052@nixpkgs.nixlore.dev>
In-Reply-To: <444137.patch.5c4a0a541a06@nixpkgs.nixlore.dev>
References: <444137@nixpkgs.nixlore.dev> <444137.patch.5c4a0a541a06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444137#discussion_r2362687052
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librepods/package.nix b/pkgs/by-name/li/librepods/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  '';
> +
> +  qtWrapperArgs = [ ''--prefix PATH : ${pulseaudio}/bin'' ];
> +
> +  meta = {
> +    description = "AirPods libreated from Apple’s ecosystem";
> +    homepage = "https://github.com/kavishdevar/librepods";
> +    changelog = "https://github.com/kavishdevar/librepods/releases/tag/${src.tag}";

```suggestion
    changelog = "https://github.com/kavishdevar/librepods/releases/tag/${finalAttrs.src.tag}";
```
