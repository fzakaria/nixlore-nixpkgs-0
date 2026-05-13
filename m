From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpantom-lsp: init at 0.7.0
Date: Wed, 13 May 2026 20:47:18 +0000
Message-ID: <504192.rc3237355833@nixpkgs.nixlore.dev>
In-Reply-To: <504192.patch.0b46bb1b0a91@nixpkgs.nixlore.dev>
References: <504192@nixpkgs.nixlore.dev> <504192.patch.0b46bb1b0a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504192#discussion_r3237355833
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phpantom-lsp/package.nix b/pkgs/by-name/ph/phpantom-lsp/package.nix

```suggestion
    changelog = "https://github.com/AJenbo/phpantom_lsp/releases/tag/${finalAttrs.src.tag}";
```

(use `finalAttrs.src.tag` instead of `finalAttrs.version`)
