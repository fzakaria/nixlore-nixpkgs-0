From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcporter: init at 0.7.3
Date: Sat, 28 Mar 2026 14:37:03 +0000
Message-ID: <504356.rc3004898901@nixpkgs.nixlore.dev>
In-Reply-To: <504356.rc3004867980@nixpkgs.nixlore.dev>
References: <504356@nixpkgs.nixlore.dev> <504356.rc3004867980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504356#discussion_r3004898901
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcporter/package.nix b/pkgs/by-name/mc/mcporter/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "mcporter";
> +  version = "0.7.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "steipete";
> +    repo = "mcporter";
> +    tag = "v${finalAttrs.version}";

rec is discouraged afaik, so I'll just keep it
