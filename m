From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zotero-mcp: init at 0.15.1
Date: Sat, 31 Oct 2026 15:06:03 +0000
Message-ID: <563759.rc4432164674@nixpkgs.nixlore.dev>
In-Reply-To: <563759.rc4419453039@nixpkgs.nixlore.dev>
References: <563759@nixpkgs.nixlore.dev> <563759.rc4419453039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563759#discussion_r4432164674
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotero-mcp/package.nix b/pkgs/by-name/zo/zotero-mcp/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "54yyyu";
> +    repo = "zotero-mcp";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-X4IfIVTp2DWCB5oCzgq8SCHUYjqOQEePq46RPKaQYyw=";
> +  };

thanks!
