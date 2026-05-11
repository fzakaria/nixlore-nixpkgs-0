From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] labar: init at 1.6.0
Date: Mon, 11 May 2026 15:33:47 +0000
Message-ID: <511988.rc3220146707@nixpkgs.nixlore.dev>
In-Reply-To: <511988.patch.00600aaf8ce4@nixpkgs.nixlore.dev>
References: <511988@nixpkgs.nixlore.dev> <511988.patch.00600aaf8ce4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511988#discussion_r3220146707
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labar/package.nix b/pkgs/by-name/la/labar/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  __structuredAttrs = true;
> +  pname = "labar";
> +  version = "1.6.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Amodio";
> +    repo = "${finalAttrs.pname}";

Please harcode this instead of referencing it.
