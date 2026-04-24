From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-ls: init at 5.10.0
Date: Fri, 24 Apr 2026 10:16:16 +0000
Message-ID: <512764.rc3137013704@nixpkgs.nixlore.dev>
In-Reply-To: <512764.rc3136953360@nixpkgs.nixlore.dev>
References: <512764@nixpkgs.nixlore.dev> <512764.rc3136953360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512764#discussion_r3137013704
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-ls/package.nix b/pkgs/by-name/gi/git-ls/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "List files and git status in a repository";
> +    homepage = "https://github.com/llimllib/git-ls";

I always forgot this thing, thank you.
