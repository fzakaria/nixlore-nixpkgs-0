From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] irmago: init at 0.19.0
Date: Thu, 25 Sep 2025 12:12:55 +0000
Message-ID: <445965.rc2378880515@nixpkgs.nixlore.dev>
In-Reply-To: <445965.patch.58a1559ccd17@nixpkgs.nixlore.dev>
References: <445965@nixpkgs.nixlore.dev> <445965.patch.58a1559ccd17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445965#discussion_r2378880515
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/irmago/package.nix b/pkgs/by-name/ir/irmago/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +        "TestVerifyInValidSig"
> +        "TestVerifyValidSig"
> +      ];
> +    in
> +    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
> +
> +  meta = {
> +    changelog = "https://github.com/privacybydesign/irmago/releases/tag/v${src.tag}";

```suggestion
    changelog = "https://github.com/privacybydesign/irmago/releases/tag/${src.tag}";
```
