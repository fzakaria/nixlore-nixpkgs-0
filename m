From: "p-louis" <p-louis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-lsp: init at 0.253.10629
Date: Thu, 18 Dec 2025 07:05:36 +0000
Message-ID: <435169.rc2629842036@nixpkgs.nixlore.dev>
In-Reply-To: <435169.rc2622181815@nixpkgs.nixlore.dev>
References: <435169@nixpkgs.nixlore.dev> <435169.rc2622181815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435169#discussion_r2629842036
X-GitHub-Login: p-louis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kotlin-lsp/package.nix b/pkgs/by-name/ko/kotlin-lsp/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  meta = {
> +    description = "LSP implementation for Kotlin code completion, linting";
> +    maintainers = with lib.maintainers; [ p-louis ];
> +    homepage = "https://github.com/Kotlin/kotlin-lsp";
> +    changelog = "https://github.com/Kotlin/kotlin-lsp/blob/kotlin-lsp/v${version}/RELEASES.md";
> +    license = lib.licenses.asl20;
> +    platforms = lib.platforms.unix;

This only applies to the latest release. The previous ones, including v0.253.10629 provide only a OS-agnostic zip
