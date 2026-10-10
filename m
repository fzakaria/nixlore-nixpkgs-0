From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] codelite: init at 18.5.0
Date: Sat, 10 Oct 2026 22:12:09 +0000
Message-ID: <570622.rc4239386061@nixpkgs.nixlore.dev>
In-Reply-To: <570622@nixpkgs.nixlore.dev>
References: <570622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570622#discussion_r4239386061
X-GitHub-Login: coolcuber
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

Is there a decent way to get rid of the submodules?
