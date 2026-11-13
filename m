From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] treewide: fix licenses
Date: Fri, 13 Nov 2026 16:48:19 +0000
Message-ID: <587622.rc4566100257@nixpkgs.nixlore.dev>
In-Reply-To: <587622.patch.27c89e741a82@nixpkgs.nixlore.dev>
References: <587622@nixpkgs.nixlore.dev> <587622.patch.27c89e741a82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587622#discussion_r4566100257
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnsmonster/package.nix b/pkgs/by-name/dn/dnsmonster/package.nix
> @@ -40,7 +40,7 @@ buildGoModule (finalAttrs: {
>      description = "Passive DNS Capture and Monitoring Toolkit";
>      homepage = "https://github.com/FenkoHQ/dnsmonster";
>      changelog = "https://github.com/FenkoHQ/dnsmonster/releases/tag/${finalAttrs.src.tag}";
> -    license = lib.licenses.gpl2Only;
> +    license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.gpl3Plus;
```
It looks like [the commit adding the licenses](https://github.com/FenkoHQ/dnsmonster/commit/d815b7f4c4556dceb3859dd77b301a94bded24dc) also added the "or (at your option) any later version" part to the source files.
