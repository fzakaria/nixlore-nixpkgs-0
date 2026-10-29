From: "sincorchetes" <sincorchetes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] codelite: init at 18.5.0
Date: Thu, 29 Oct 2026 20:22:17 +0000
Message-ID: <570622.rc4417475932@nixpkgs.nixlore.dev>
In-Reply-To: <570622.rc4239386061@nixpkgs.nixlore.dev>
References: <570622@nixpkgs.nixlore.dev> <570622.rc4239386061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570622#discussion_r4417475932
X-GitHub-Login: sincorchetes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codelite/package.nix b/pkgs/by-name/co/codelite/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "eranif";
> +    repo = "codelite";
> +    tag = finalAttrs.version;
> +    hash = "sha256-77pUP/zozo24Tx+yR37FDYI+nzPDW7YXyvR9+4jCSyE=";
> +    fetchSubmodules = true;

Hi! Somebody here?
