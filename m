From: "Yethal" <Yethal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailsnitch: init at 1.4.0
Date: Tue, 06 Jan 2026 14:45:07 +0000
Message-ID: <477405.rc2665169122@nixpkgs.nixlore.dev>
In-Reply-To: <477405.rc2664965805@nixpkgs.nixlore.dev>
References: <477405@nixpkgs.nixlore.dev> <477405.rc2664965805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477405#discussion_r2665169122
X-GitHub-Login: Yethal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tailsnitch/package.nix b/pkgs/by-name/ta/tailsnitch/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";
> +
> +  meta = {
> +    homepage = "https://github.com/Adversis/tailsnitch";
> +    changelog = "https://github.com/Adversis/tailsnitch/releases/tag/v${finalAttrs.version}";
> +    description = "A security auditor for Tailscale configurations. Scans your tailnet for misconfigurations, overly permissive access controls, and security best practice violations";

Fixed
