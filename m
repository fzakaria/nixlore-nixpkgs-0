From: "abuibrahim" <abuibrahim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ziggity: init at 0.62.0
Date: Mon, 19 Oct 2026 21:19:14 +0000
Message-ID: <570288.rc4318980110@nixpkgs.nixlore.dev>
In-Reply-To: <570288.rc4318412124@nixpkgs.nixlore.dev>
References: <570288@nixpkgs.nixlore.dev> <570288.rc4318412124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570288#discussion_r4318980110
X-GitHub-Login: abuibrahim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/ziggity/package.nix b/pkgs/by-name/zi/ziggity/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Fast, keyboard-driven terminal UI for Git";
> +    homepage = "https://ziggity.dev";
> +    changelog = "https://github.com/simoarpe/ziggity/releases/tag/v${finalAttrs.version}";

applied.
