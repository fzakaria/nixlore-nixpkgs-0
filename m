From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mavlink2rest: init at 1.1.1
Date: Fri, 13 Nov 2026 19:01:41 +0000
Message-ID: <583736.rc4567417384@nixpkgs.nixlore.dev>
In-Reply-To: <583736.rc4517555450@nixpkgs.nixlore.dev>
References: <583736@nixpkgs.nixlore.dev> <583736.rc4517555450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583736#discussion_r4567417384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mavlink2rest/package.nix b/pkgs/by-name/ma/mavlink2rest/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  versionCheckHook,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "mavlink2rest";
> +  version = "1.1.1";
> +
> +  # Source builds need HTML and JS assets bundled at build time.

Please update the comment to better explain this. Try to keep it not to long.
