From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.brax: changelog
Date: Wed, 15 Apr 2026 17:39:28 +0000
Message-ID: <490836.rc3088307512@nixpkgs.nixlore.dev>
In-Reply-To: <490836.patch.60290a41014c@nixpkgs.nixlore.dev>
References: <490836@nixpkgs.nixlore.dev> <490836.patch.60290a41014c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490836#discussion_r3088307512
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brax/default.nix b/pkgs/development/python-modules/brax/default.nix
> @@ -105,9 +105,10 @@ buildPythonPackage rec {
>    ];
>  
>    meta = {
> +    changelog = "https://github.com/google/brax/blob/main/docs/release-notes/${finalAttrs.version}.md";

```suggestion
    changelog = "https://github.com/google/brax/blob/main/docs/release-notes/${finalAttrs.src.tag}.md";
```
`finalAttrs.version` is `0.14.1`
But the file is `v0.14.1.md`
