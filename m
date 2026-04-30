From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghdump: init at 0.1.1
Date: Thu, 30 Apr 2026 08:27:14 +0000
Message-ID: <514104.rc3166597948@nixpkgs.nixlore.dev>
In-Reply-To: <514104.rc3166413607@nixpkgs.nixlore.dev>
References: <514104@nixpkgs.nixlore.dev> <514104.rc3166413607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514104#discussion_r3166597948
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghdump/package.nix b/pkgs/by-name/gh/ghdump/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    changelog = "https://github.com/drupol/ghdump/releases/tag/${finalAttrs.version}";

Have you seen this ? https://github.com/NixOS/nixpkgs/issues/367739#issuecomment-2560298636

What should we do in the end ?
