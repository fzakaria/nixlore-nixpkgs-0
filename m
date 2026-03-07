From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n8n-nodes-evolution-api: init at 1.0.4
Date: Sat, 07 Mar 2026 13:44:51 +0000
Message-ID: <488859.rc2899752789@nixpkgs.nixlore.dev>
In-Reply-To: <488859.patch.7acd9b4f4db7@nixpkgs.nixlore.dev>
References: <488859@nixpkgs.nixlore.dev> <488859.patch.7acd9b4f4db7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488859#discussion_r2899752789
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n-nodes-evolution-api/package.nix b/pkgs/by-name/n8/n8n-nodes-evolution-api/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "n8n-nodes-evolution-api";
> +  version = "1.0.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "oriondesign2015";
> +    repo = "n8n-nodes-evolution-api";
> +    rev = "9b42ef43ba408c109666ec4e09a2e5622ad2d016";

Note: weird that they made a release for 1.0.4 on https://www.npmjs.com/package/n8n-nodes-evolution-api?activeTab=versions but didn't create a git tag (latest is @1.0.2). No changes needed from our side.
