From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rapidraw: init at 1.2.12
Date: Wed, 16 Jul 2025 16:22:37 +0000
Message-ID: <425819.rc2210904166@nixpkgs.nixlore.dev>
In-Reply-To: <425819.patch.d63cfc8af389@nixpkgs.nixlore.dev>
References: <425819@nixpkgs.nixlore.dev> <425819.patch.d63cfc8af389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425819#discussion_r2210904166
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +  meta = with lib; {
> +    description = "A blazingly-fast, non-destructive, and GPU-accelerated RAW image editor built with performance in mind";
> +    homepage = "https://github.com/CyberTimon/RapidRAW";
> +    license = licenses.agpl3Only;
> +    mainProgram = "rapidraw";
> +    maintainers = with maintainers; [ taciturnaxolotl ];
> +    platforms = platforms.linux ++ platforms.darwin;
> +  };

```suggestion
  meta = {
    description = "Blazingly-fast, non-destructive, and GPU-accelerated RAW image editor built with performance in mind";
    homepage = "https://github.com/CyberTimon/RapidRAW";
    license = lib.licenses.agpl3Only;
    mainProgram = "rapidraw";
    maintainers = with lib.maintainers; [ taciturnaxolotl ];
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
  };
```
