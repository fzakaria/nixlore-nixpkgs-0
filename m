From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.litellm: 1.102.1 -> 1.106.2
Date: Wed, 14 Oct 2026 22:20:08 +0000
Message-ID: <568832.rc4276891080@nixpkgs.nixlore.dev>
In-Reply-To: <568832.patch.835ada420ee4@nixpkgs.nixlore.dev>
References: <568832@nixpkgs.nixlore.dev> <568832.patch.835ada420ee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568832#discussion_r4276891080
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm-sandbox/default.nix b/pkgs/development/python-modules/llm-sandbox/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  pname = "llm-sandbox";
> +  version = "0.3.45";
> +  pyproject = true;
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  # tagged pyproject.toml has the wrong version

We can just use pyprojectVersionPatchHook to fix that
