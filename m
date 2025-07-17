From: "taciturnaxolotl" <taciturnaxolotl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rapidraw: init at 1.2.12
Date: Thu, 17 Jul 2025 13:27:00 +0000
Message-ID: <425819.rc2213349031@nixpkgs.nixlore.dev>
In-Reply-To: <425819.rc2212845214@nixpkgs.nixlore.dev>
References: <425819@nixpkgs.nixlore.dev> <425819.rc2212845214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425819#discussion_r2213349031
X-GitHub-Login: taciturnaxolotl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +  pname = "rapidraw";
> +  version = "1.2.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "CyberTimon";
> +    repo = "RapidRAW";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-fNTDNGnVgmZ+Ys05IcH6vX3RcBzASgawWBvtZicAPMU=";

oh wow that's weird; i just reran the build and didn't get any hash mismatches. maybe there is a weird caching thing on my end
