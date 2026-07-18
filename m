From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] norgolith: 0.4.0 -> 1.3.1, norgolith-mcp: init at 1.1.0, norgolith-plugin-sdk: init at 1.1.1
Date: Sat, 18 Jul 2026 12:55:50 +0000
Message-ID: <543045.rc3608400406@nixpkgs.nixlore.dev>
In-Reply-To: <543045.patch.a34d4902af8b@nixpkgs.nixlore.dev>
References: <543045@nixpkgs.nixlore.dev> <543045.patch.a34d4902af8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543045#discussion_r3608400406
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/norgolith-plugin-sdk/package.nix b/pkgs/by-name/no/norgolith-plugin-sdk/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "norgolith-plugin-sdk";
> +  version = "1.1.1";
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "norgolith";
> +    repo = "core";
> +    tag = "${finalAttrs.pname}-v${finalAttrs.version}";

as below
