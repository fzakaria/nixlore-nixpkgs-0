From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-pass-cli: init at 1.3.2
Date: Sat, 03 Jan 2026 02:15:39 +0000
Message-ID: <470407.rc2658651679@nixpkgs.nixlore.dev>
In-Reply-To: <470407.patch.38f3cf20165f@nixpkgs.nixlore.dev>
References: <470407@nixpkgs.nixlore.dev> <470407.patch.38f3cf20165f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470407#discussion_r2658651679
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-pass-cli/package.nix b/pkgs/by-name/pr/proton-pass-cli/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    mainProgram = "pass-cli";
> +    maintainers = with lib.maintainers; [ delafthi ];
> +    platforms = [
> +      "aarch64-darwin"
> +      "aarch64-linux"
> +      "x86_64-darwin"
> +      "x86_64-linux"
> +    ];

```suggestion
    platforms = lib.attrNames sources;
```
