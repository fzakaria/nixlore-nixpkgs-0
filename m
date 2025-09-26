From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] turingplus: init at 6.2.1, opentxl: init at 11.3.7
Date: Fri, 26 Sep 2025 05:26:47 +0000
Message-ID: <446211.rc2380904707@nixpkgs.nixlore.dev>
In-Reply-To: <446211.patch.b4bd28b16031@nixpkgs.nixlore.dev>
References: <446211@nixpkgs.nixlore.dev> <446211.patch.b4bd28b16031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446211#discussion_r2380904707
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentxl/package.nix b/pkgs/by-name/op/opentxl/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Open-source compiler for the Txl language";
> +    mainProgram = "txl";
> +    platforms = [ "x86_64-linux" ];
> +    homepage = "https://github.com/CordyJ/OpenTxl";
> +    downloadPage = "https://github.com/CordyJ/OpenTxl/releases";
> +    changelog = "https://github.com/CordyJ/OpenTxl/releases";

here we specify a specific revision of the changelog
```suggestion
    changelog = "https://github.com/CordyJ/OpenTxl/releases/tag/v${finalAttrs.version}";
```
