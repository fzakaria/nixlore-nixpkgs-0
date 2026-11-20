From: "0-a-9-5-6" <0-a-9-5-6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale-gui: 1.98.5 -> 1.104.7
Date: Fri, 20 Nov 2026 23:03:40 +0000
Message-ID: <587925.rc4648698334@nixpkgs.nixlore.dev>
In-Reply-To: <587925.patch.d5a5c303c1a8@nixpkgs.nixlore.dev>
References: <587925@nixpkgs.nixlore.dev> <587925.patch.d5a5c303c1a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587925#discussion_r4648698334
X-GitHub-Login: 0-a-9-5-6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tailscale-gui/package.nix b/pkgs/by-name/ta/tailscale-gui/package.nix
> @@ -35,11 +37,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      cd Distribution.pkg
>      pbzx -n Payload | cpio -i
>  
> -    mkdir -p $out/Applications/Tailscale.app
> +    mkdir -p $out/Applications
>      mkdir -p $out/bin

```suggestion
```

`makeWrapper` can take care of this, then
