From: "Soliprem" <Soliprem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] watt: init at 1.2.0
Date: Fri, 12 Jun 2026 17:34:40 +0000
Message-ID: <530895.rc3405154108@nixpkgs.nixlore.dev>
In-Reply-To: <530895.rc3403229725@nixpkgs.nixlore.dev>
References: <530895@nixpkgs.nixlore.dev> <530895.rc3403229725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530895#discussion_r3405154108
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

(same goes for the others, don't want to spam you with notifications, though, so I won't reply to all the reqs)
