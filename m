From: "henrikvtcodes" <henrikvtcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stax: init at v0.25.1
Date: Wed, 18 Mar 2026 20:42:02 +0000
Message-ID: <496630.rc2956121956@nixpkgs.nixlore.dev>
In-Reply-To: <496630.rc2943530462@nixpkgs.nixlore.dev>
References: <496630@nixpkgs.nixlore.dev> <496630.rc2943530462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496630#discussion_r2956121956
X-GitHub-Login: henrikvtcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stax/package.nix b/pkgs/by-name/st/stax/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  doInstallCheck = true;
> +  doCheck = false;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";
> +
> +  meta = {
> +    description = "The fastest stacked-branch workflow for Git. Interactive TUI, smart PRs, safe undo. Written in Rust. ";

Fixed in squashed commit! Thanks for the detailed feedback.
