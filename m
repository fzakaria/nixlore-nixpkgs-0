From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Full: obsolete and remove
Date: Sat, 30 Aug 2025 12:32:53 +0000
Message-ID: <433833.rc2311925406@nixpkgs.nixlore.dev>
In-Reply-To: <433833.patch.fb9155a57662@nixpkgs.nixlore.dev>
References: <433833@nixpkgs.nixlore.dev> <433833.patch.fb9155a57662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433833#discussion_r2311925406
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluez-headers/package.nix b/pkgs/by-name/bl/bluez-headers/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    changelog = "https://git.kernel.org/pub/scm/bluetooth/bluez.git/tree/ChangeLog?h=${finalAttrs.version}";
> +    license = with lib.licenses; [
> +      bsd2
> +      gpl2Plus
> +      lgpl21Plus
> +      mit
> +    ];
> +    mainProgram = "btinfo";

```suggestion
```
`mainProgram` on a headers-only package is silly
