From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fontc: init at 0.3.0, googlesans-code: init at 6.000
Date: Sun, 03 Aug 2025 14:11:39 +0000
Message-ID: <430178.rc2249993932@nixpkgs.nixlore.dev>
In-Reply-To: <430178.patch.d8c4d45f7fa0@nixpkgs.nixlore.dev>
References: <430178@nixpkgs.nixlore.dev> <430178.patch.d8c4d45f7fa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430178#discussion_r2249993932
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fontc/package.nix b/pkgs/by-name/fo/fontc/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  meta = {
> +    description = "Wherein we pursue oxidizing (context: https://github.com/googlefonts/oxidize) fontmake";
> +    homepage = "https://github.com/googlefonts/fontc";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ shiphan ];
> +    mainProgram = "fontc";
> +  };

```suggestion
  meta = {
    description = "Wherein we pursue oxidizing fontmake";
    homepage = "https://github.com/googlefonts/fontc";
    changelog = "https://github.com/googlefonts/fontc/releases/tag/${src.tag}";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ shiphan ];
    mainProgram = "fontc";
  };
```
