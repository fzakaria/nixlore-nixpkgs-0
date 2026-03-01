From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udpipe1: init at version 1.4.0
Date: Sun, 01 Mar 2026 04:19:06 +0000
Message-ID: <458819.rc2868396807@nixpkgs.nixlore.dev>
In-Reply-To: <458819.patch.3af88017de31@nixpkgs.nixlore.dev>
References: <458819@nixpkgs.nixlore.dev> <458819.patch.3af88017de31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458819#discussion_r2868396807
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udpipe1/package.nix b/pkgs/by-name/ud/udpipe1/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    description = "UDPipe: Trainable pipeline for tokenizing, tagging, lemmatizing and parsing Universal Treebanks and other CoNLL-U files";
> +    homepage = "https://github.com/ufal/udpipe";
> +    changelog = "https://github.com/ufal/udpipe/blob/${finalAttrs.version}/CHANGES.md";
> +    license = licenses.mpl20;
> +    maintainers = with lib.maintainers; [ unhammer ];
> +    mainProgram = "udpipe";
> +    platforms = platforms.all;
> +  };

```suggestion
  meta = {
    description = "Trainable pipeline for tokenizing, tagging, lemmatizing and parsing Universal Treebanks and other CoNLL-U files";
    homepage = "https://github.com/ufal/udpipe";
    changelog = "https://github.com/ufal/udpipe/blob/${finalAttrs.version}/CHANGES.md";
    license = lib.licenses.mpl20;
    maintainers = with lib.maintainers; [ unhammer ];
    mainProgram = "udpipe";
    platforms = lib.platforms.all;
  };
```
