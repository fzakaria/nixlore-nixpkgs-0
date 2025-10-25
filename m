From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.chipwhisperer: init at 5.7.0
Date: Sat, 25 Oct 2025 08:38:55 +0000
Message-ID: <454070.rc2462667417@nixpkgs.nixlore.dev>
In-Reply-To: <454070.patch.70285b8aaa8d@nixpkgs.nixlore.dev>
References: <454070@nixpkgs.nixlore.dev> <454070.patch.70285b8aaa8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454070#discussion_r2462667417
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chipwhisperer/default.nix b/pkgs/development/python-modules/chipwhisperer/default.nix
> @@ -0,0 +1,120 @@
> [...]
> +  disabledTests = [ "TestCPA" ]; # Tries to open a tutorial project
> +
> +  meta = with lib; {
> +    description = "Toolchain for side-channel power analysis and glitching attacks";
> +    homepage = "https://github.com/newaetech/chipwhisperer";
> +    changelog = "https://github.com/newaetech/chipwhisperer/releases/tag/${version}";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.krishnans2006 ];

```suggestion
    maintainers = [ lib.maintainers.krishnans2006 ];
```
