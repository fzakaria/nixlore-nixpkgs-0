From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-lsp: init at 0.253.10629
Date: Wed, 20 Aug 2025 04:57:53 +0000
Message-ID: <435169.rc2286982520@nixpkgs.nixlore.dev>
In-Reply-To: <435169.patch.8713d58358e2@nixpkgs.nixlore.dev>
References: <435169@nixpkgs.nixlore.dev> <435169.patch.8713d58358e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435169#discussion_r2286982520
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kotlin-lsp/package.nix b/pkgs/by-name/ko/kotlin-lsp/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  meta = {
> +    description = "Kotlin LSP";
> +    longDescription = ''
> +      Official LSP implementation for Kotlin code completion, linting and more
> +      for any editor/IDE'';
> +    maintainers = with lib.maintainers; [ p-louis ];
> +    homepage = "https://github.com/Kotlin/kotlin-lsp";
> +    changelog = "https://github.com/Kotlin/kotlin-lsp/blob/main/RELEASES.md";

```suggestion
    changelog = "https://github.com/Kotlin/kotlin-lsp/blob/kotlin-lsp/v{version}/RELEASES.md";
```
shoudle be better
