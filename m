From: "Soliprem" <Soliprem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] watt: init at 1.2.0
Date: Fri, 12 Jun 2026 17:34:03 +0000
Message-ID: <530895.rc3405150059@nixpkgs.nixlore.dev>
In-Reply-To: <530895.rc3403229725@nixpkgs.nixlore.dev>
References: <530895@nixpkgs.nixlore.dev> <530895.rc3403229725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530895#discussion_r3405150059
X-GitHub-Login: Soliprem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/watt/package.nix b/pkgs/by-name/wa/watt/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "watt";
> +  version = "1.2.0";
> +  __structuredAttrs = true;
> +  src = fetchFromGitHub {
> +    owner = "notashelf";
> +    repo = "watt";
> +    rev = "v${finalAttrs.version}";

Not sure what the etiquette in the repo is for marking requests as resolved, so I'll just reply to say I applied the change and amended the commit with it
