From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cy: init at 1.12.0
Date: Mon, 02 Nov 2026 19:46:31 +0000
Message-ID: <558654.rc4446964773@nixpkgs.nixlore.dev>
In-Reply-To: <558654.patch.35c954b682a3@nixpkgs.nixlore.dev>
References: <558654@nixpkgs.nixlore.dev> <558654.patch.35c954b682a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558654#discussion_r4446964773
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cy/package.nix b/pkgs/by-name/cy/cy/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +}:
> +buildGoModule (finalAttrs: {
> +  pname = "cy";
> +  version = "1.12.0";
> +  src = fetchFromGitHub {
> +    owner = "cfoust";
> +    repo = "cy";
> +    rev = "v${finalAttrs.version}";

`tag = "v${finalAttrs.version}";`
