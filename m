From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghdump: init at 0.1.1
Date: Thu, 30 Apr 2026 14:00:04 +0000
Message-ID: <514104.rc3168462413@nixpkgs.nixlore.dev>
In-Reply-To: <514104.rc3166413607@nixpkgs.nixlore.dev>
References: <514104@nixpkgs.nixlore.dev> <514104.rc3166413607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514104#discussion_r3168462413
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

OK I'll leave it as it is for now then. In any case, I'll do the necessary changes if it is needed !

Thanks
