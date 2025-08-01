From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnsh: init at 0.1.5
Date: Fri, 01 Aug 2025 14:10:05 +0000
Message-ID: <430126.rc2248088069@nixpkgs.nixlore.dev>
In-Reply-To: <430126.patch.40a1c2ea56bc@nixpkgs.nixlore.dev>
References: <430126@nixpkgs.nixlore.dev> <430126.patch.40a1c2ea56bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430126#discussion_r2248088069
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rn/rnsh/package.nix b/pkgs/by-name/rn/rnsh/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/acehoss/rnsh";
> +    description = "command-line utility that facilitates shell sessions over Reticulum";
> +    mainProgram = "rnsh";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ qbit ];
> +  };

```suggestion
  meta = {
    homepage = "https://github.com/acehoss/rnsh";
    changelog = "https://github.com/acehoss/rnsh/releases/tag/${src.tag}";
    description = "Command-line utility that facilitates shell sessions over Reticulum";
    mainProgram = "rnsh";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ qbit ];
  };
```
