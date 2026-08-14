From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ouroboros-ai: init at 0.51.1
Date: Fri, 14 Aug 2026 06:46:38 +0000
Message-ID: <551171.rc3781667797@nixpkgs.nixlore.dev>
In-Reply-To: <551171.patch.d487ed05f72c@nixpkgs.nixlore.dev>
References: <551171@nixpkgs.nixlore.dev> <551171.patch.d487ed05f72c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551171#discussion_r3781667797
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/ouroboros-ai/package.nix b/pkgs/by-name/ou/ouroboros-ai/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +python3Packages.buildPythonApplication (finalAttrs: {
> +  pname = "ouroboros-ai";
> +  version = "0.51.1";
> +  pyproject = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchPypi {

Prefer `fetchFromGitHub` when possible.
