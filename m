From: "N4CH723HR3R" <N4CH723HR3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emissary: include necessary dynamic library guis, and 0.3.1 -> 0.4.0
Date: Tue, 28 Apr 2026 23:30:05 +0000
Message-ID: <510027.rc3157810960@nixpkgs.nixlore.dev>
In-Reply-To: <510027.patch.e375f3d7edd3@nixpkgs.nixlore.dev>
References: <510027@nixpkgs.nixlore.dev> <510027.patch.e375f3d7edd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510027#discussion_r3157810960
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emissary/package.nix b/pkgs/by-name/em/emissary/package.nix
> @@ -2,39 +2,57 @@
> [...]
> +
>    meta = {
> -    changelog = "https://github.com/altonen/emissary/releases/tag/${finalAttrs.version}";
> +    changelog = "https://github.com/eepnet/emissary/releases/tag/${finalAttrs.version}";
>      description = "Rust implementation of the I2P protocol stack";
> -    homepage = "https://altonen.github.io/emissary/";
> -    license = lib.licenses.mit; # https://github.com/altonen/emissary/blob/master/LICENSE (found an apache2 as well but thats for https://github.com/altonen/emissary/commit/c4a1c849ebfceba892adce53f512f1f099721de2)
> +    homepage = "https://eepnet.github.io/emissary/";

```suggestion
    homepage = "https://eepnet.github.io/emissary/";
    changelog = "https://github.com/eepnet/emissary/releases";
```
