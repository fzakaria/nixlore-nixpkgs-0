From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] subconverter: init at 0.9.0-unstable-2025-11-08
Date: Fri, 19 Dec 2025 22:57:24 +0000
Message-ID: <472539.rc2636517182@nixpkgs.nixlore.dev>
In-Reply-To: <472539.patch.b171533ebde4@nixpkgs.nixlore.dev>
References: <472539@nixpkgs.nixlore.dev> <472539.patch.b171533ebde4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472539#discussion_r2636517182
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/subconverter/package.nix b/pkgs/by-name/su/subconverter/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Utility to convert between various subscription format";

The description should use plural "formats" instead of singular "format" to be grammatically correct: "Utility to convert between various subscription formats".
```suggestion
    description = "Utility to convert between various subscription formats";
```
