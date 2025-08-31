From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] mado: init at 0.3.0
Date: Sun, 31 Aug 2025 14:23:51 +0000
Message-ID: <438541.rc2312487812@nixpkgs.nixlore.dev>
In-Reply-To: <438541.r3171647819@nixpkgs.nixlore.dev>
References: <438541@nixpkgs.nixlore.dev> <438541.r3171647819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438541#discussion_r2312487812
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mado/package.nix b/pkgs/by-name/ma/mado/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    mainProgram = "mado";
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +      "x86_64-darwin"
> +      "aarch64-darwin"
> +    ];
> +  };

```suggestion
  meta = {
    description = "A fast Markdown linter written in Rust";
    homepage = "https://github.com/akiomik/mado";
    license = lib.licenses.asl20;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    maintainers = with lib.maintainers; [ jasonxue ];
    mainProgram = "mado";
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
      "x86_64-darwin"
      "aarch64-darwin"
    ];
  };
```
