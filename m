From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.4.106 -> 6.4.128
Date: Thu, 23 Apr 2026 01:15:30 +0000
Message-ID: <512461.rc3127771994@nixpkgs.nixlore.dev>
In-Reply-To: <512461.patch.0f954232f573@nixpkgs.nixlore.dev>
References: <512461@nixpkgs.nixlore.dev> <512461.patch.0f954232f573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512461#discussion_r3127771994
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/metasploit/default.nix b/pkgs/tools/security/metasploit/default.nix
> @@ -18,13 +18,13 @@ let
> [...]
> +  version = "6.4.128";
>  
>    src = fetchFromGitHub {
>      owner = "rapid7";
>      repo = "metasploit-framework";
>      tag = finalAttrs.version;
> -    hash = "sha256-FpSx6CuVa2fOCoJesQcK+Nft+6k8iPDKyGvTec8TMbo=";
> +    hash = "sha256-rIWk5lkPtwIrCF/JmyvZgkeX6vM81Rl4edJWAloOksU=";

PR description still contains the template text but doesn’t include a changelog link or a summary of notable upstream changes for the 6.4.106 → 6.4.128 update. Please add a brief summary and link to upstream release notes / compare view (or highlight any breaking changes), since this update pulls in multiple dependency bumps (e.g., Rails patchlevel, Puma 8).
