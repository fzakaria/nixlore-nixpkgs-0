From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Feat add git fleet
Date: Tue, 10 Feb 2026 22:50:03 +0000
Message-ID: <489137.rc2790663102@nixpkgs.nixlore.dev>
In-Reply-To: <489137.patch.28360233aa5a@nixpkgs.nixlore.dev>
References: <489137@nixpkgs.nixlore.dev> <489137.patch.28360233aa5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489137#discussion_r2790663102
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-fleet/package.nix b/pkgs/by-name/gi/git-fleet/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +    versionCheckProgramArg = "--version";
> +    versionCheckPhase = ''
> +      runHook preInstallCheck
> +
> +      $versionCheckProgram $versionCheckProgramArg
> +
> +      runHook postInstallCheck
> +    '';

I don't think you need these
