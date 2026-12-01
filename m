From: "Holiu618" <Holiu618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexwalk: init at 2.2.1
Date: Tue, 01 Dec 2026 13:20:43 +0000
Message-ID: <596059.rc4754708418@nixpkgs.nixlore.dev>
In-Reply-To: <596059.patch.e889043c3f61@nixpkgs.nixlore.dev>
References: <596059@nixpkgs.nixlore.dev> <596059.patch.e889043c3f61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596059#discussion_r4754708418
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hexwalk/package.nix b/pkgs/by-name/he/hexwalk/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    qt6.qtcharts
> +    xz
> +  ];
> +
> +  meta = {
> +    description = "Hex Viewer/Editor/Analyzer";
> +    homepage = "https://www.hexwalk.com/";
> +    changelog = "https://github.com/gcarmix/HexWalk/releases/tag/${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/gcarmix/HexWalk/releases/tag/v${finalAttrs.version}";
```
