From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gh-enhance: init at 0.5.1
Date: Mon, 16 Mar 2026 23:35:59 +0000
Message-ID: <498410.rc2943568050@nixpkgs.nixlore.dev>
In-Reply-To: <498410.patch.52dab99f6c6e@nixpkgs.nixlore.dev>
References: <498410@nixpkgs.nixlore.dev> <498410.patch.52dab99f6c6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498410#discussion_r2943568050
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-enhance/package.nix b/pkgs/by-name/gh/gh-enhance/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
> +  doInstallCheck = true;
> +
> +  meta = {
> +    changelog = "https://github.com/dlvhdr/gh-enhance/releases/tag/${finalAttrs.src.rev}";
> +    description = "A Blazingly Fast Terminal UI for GitHub Actions";

```suggestion
    description = "Terminal UI for GitHub Actions";
```
