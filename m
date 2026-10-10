From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] riffle: init at 1.0.4
Date: Sat, 10 Oct 2026 22:41:01 +0000
Message-ID: <570928.rc4239460422@nixpkgs.nixlore.dev>
In-Reply-To: <570928.patch.fc03ecddaf64@nixpkgs.nixlore.dev>
References: <570928@nixpkgs.nixlore.dev> <570928.patch.fc03ecddaf64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570928#discussion_r4239460422
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/riffle/package.nix b/pkgs/by-name/ri/riffle/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  pythonImportsCheck = [ "flashcard_viewer" ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Desktop app for studying HTML and React flashcard decks with quizzes and progress tracking";
> +    homepage = "https://github.com/Naved124/riffle";
> +    changelog = "https://github.com/Naved124/riffle/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/Naved124/riffle/releases/tag/${finalAttrs.src.tag}";
```
