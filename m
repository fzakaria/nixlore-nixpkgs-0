From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghdump: init at 0.1.1
Date: Thu, 30 Apr 2026 12:36:58 +0000
Message-ID: <514104.rc3167944622@nixpkgs.nixlore.dev>
In-Reply-To: <514104.rc3166413607@nixpkgs.nixlore.dev>
References: <514104@nixpkgs.nixlore.dev> <514104.rc3166413607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514104#discussion_r3167944622
X-GitHub-Login: GaetanLepage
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

Looks like it's yet another thing were no consensus has been reached...
I use `finalAttrs.src.tag` most of the time, but I don't feel super strongly about it.
