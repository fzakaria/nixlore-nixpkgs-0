From: "examosa" <examosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] within: init at 1.1.4
Date: Tue, 21 Oct 2025 22:18:36 +0000
Message-ID: <450469.rc2449850419@nixpkgs.nixlore.dev>
In-Reply-To: <450469.rc2446473263@nixpkgs.nixlore.dev>
References: <450469@nixpkgs.nixlore.dev> <450469.rc2446473263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450469#discussion_r2449850419
X-GitHub-Login: examosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/within/package.nix b/pkgs/by-name/wi/within/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  stdenv,
> +}:
> +let
> +  pname = "within";
> +  version = "1.1.4";
> +  homepage = "https://github.com/sjmulder/within";
> +in
> +stdenv.mkDerivation {

Thanks for the review! To clarify: are you suggesting to replace the `let in` expression with `finalAttrs` or just add it as an unused argument? I was originally using `finalAttrs`, but seeing #310373 made me think it was discouraged.
