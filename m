From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove obsolete x86_64-darwin code
Date: Fri, 23 Oct 2026 18:12:11 +0000
Message-ID: <572291.rc4362814759@nixpkgs.nixlore.dev>
In-Reply-To: <572291.patch.dabcce9f7228@nixpkgs.nixlore.dev>
References: <572291@nixpkgs.nixlore.dev> <572291.patch.dabcce9f7228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572291#discussion_r4362814759
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edk2-uefi-shell/package.nix b/pkgs/by-name/ed/edk2-uefi-shell/package.nix
> @@ -56,6 +56,6 @@ edk2.mkDerivation "ShellPkg/ShellPkg.dsc" (finalAttrs: {
>        LunNova
>        mjoerg
>      ];
> -    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
> +    broken = stdenv.hostPlatform.isDarwin;

```suggestion
```

edk2-uefi-shell appears to build on aarch64-darwin.
