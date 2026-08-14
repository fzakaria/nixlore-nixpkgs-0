From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amber-lsp: init at 0.3.0
Date: Fri, 14 Aug 2026 14:59:01 +0000
Message-ID: <541013.rc3784842222@nixpkgs.nixlore.dev>
In-Reply-To: <541013.rc3784777357@nixpkgs.nixlore.dev>
References: <541013@nixpkgs.nixlore.dev> <541013.rc3784777357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541013#discussion_r3784842222
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amber-lsp/package.nix b/pkgs/by-name/am/amber-lsp/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pname = "amber-lsp";
> +  version = "0.3.0";
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "amber-lang";
> +    repo = "amber-lsp";
> +    rev = "v${finalAttrs.version}";

Good point! Fixed and thanks for the review
