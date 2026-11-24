From: "Circuit-Overtime" <Circuit-Overtime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plum: init at 2.2.0
Date: Tue, 24 Nov 2026 13:03:49 +0000
Message-ID: <592489.rc4680371903@nixpkgs.nixlore.dev>
In-Reply-To: <592489.rc4680183113@nixpkgs.nixlore.dev>
References: <592489@nixpkgs.nixlore.dev> <592489.rc4680183113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592489#discussion_r4680371903
X-GitHub-Login: Circuit-Overtime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plum/package.nix b/pkgs/by-name/pl/plum/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  versionCheckProgramArg = "version";
> +  doInstallCheck = true;
> +
> +  meta = {
> +    description = "Small, fast, memory-safe programming language";
> +    homepage = "https://plum.elixpo.com";
> +    changelog = "https://github.com/plumlang/plumlang/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    license = lib.licenses.asl20;

Edited L 39 with a change addressing this 😄
