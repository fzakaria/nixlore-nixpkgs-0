From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bine: init at 0.10.2
Date: Mon, 30 Mar 2026 13:45:18 +0000
Message-ID: <504918.rc3009906378@nixpkgs.nixlore.dev>
In-Reply-To: <504918.patch.d0609b03d871@nixpkgs.nixlore.dev>
References: <504918@nixpkgs.nixlore.dev> <504918.patch.d0609b03d871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504918#discussion_r3009906378
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bine/package.nix b/pkgs/by-name/bi/bine/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    changelog = "https://github.com/hymkor/bine/blob/${finalAttrs.src.tag}/CHANGELOG_ja.md";

Any reason why you're using the Japanese changelog?
