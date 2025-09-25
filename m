From: "jorritvanderheide" <jorritvanderheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] irmago: init at 0.19.0
Date: Thu, 25 Sep 2025 14:01:39 +0000
Message-ID: <445965.rc2379242151@nixpkgs.nixlore.dev>
In-Reply-To: <445965.rc2378880515@nixpkgs.nixlore.dev>
References: <445965@nixpkgs.nixlore.dev> <445965.rc2378880515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445965#discussion_r2379242151
X-GitHub-Login: jorritvanderheide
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

PrivacyByDesign appends a v to their version numbers, so https://github.com/privacybydesign/irmago/releases/tag/0.18.1 doesnt work but https://github.com/privacybydesign/irmago/releases/tag/v0.18.1 does.
