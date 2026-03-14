From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-greeter: apply upstream patch for security hardening
Date: Sat, 14 Mar 2026 23:44:50 +0000
Message-ID: <499524.rc2935996596@nixpkgs.nixlore.dev>
In-Reply-To: <499524.patch.64db9dd59be4@nixpkgs.nixlore.dev>
References: <499524@nixpkgs.nixlore.dev> <499524.patch.64db9dd59be4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499524#discussion_r2935996596
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-greeter/package.nix b/pkgs/by-name/co/cosmic-greeter/package.nix
> @@ -29,7 +30,33 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +      hash = "sha256-hr4wl5s0KSiAPA0w/yi1GTDHXHoptZabK8N2C2LERhI=";
> +    })
> +  ];
> +
> +  patches = [
> +    (fetchpatch2 {
> +      # https://github.com/pop-os/cosmic-greeter/pull/426
> +      name = "security-hardening-Cargo.patch";

```suggestion
      name = "security-hardening.patch";
```
