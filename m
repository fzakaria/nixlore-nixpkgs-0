From: "yet-another-npc" <yet-another-npc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] midicomp: init at 0.2.0
Date: Tue, 24 Nov 2026 04:35:45 +0000
Message-ID: <592184.rc4675564089@nixpkgs.nixlore.dev>
In-Reply-To: <592184.rc4669500339@nixpkgs.nixlore.dev>
References: <592184@nixpkgs.nixlore.dev> <592184.rc4669500339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592184#discussion_r4675564089
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/midicomp/package.nix b/pkgs/by-name/mi/midicomp/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  doCheck = true;
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";

Removed it. "--version" flag invoke two flags i.e., itself and "--help".
