From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.litellm: 1.102.1 -> 1.106.2
Date: Wed, 14 Oct 2026 12:02:05 +0000
Message-ID: <568832.rc4270473569@nixpkgs.nixlore.dev>
In-Reply-To: <568832.patch.303374f4ad39@nixpkgs.nixlore.dev>
References: <568832@nixpkgs.nixlore.dev> <568832.patch.303374f4ad39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568832#discussion_r4270473569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/litellm/package.nix b/pkgs/by-name/li/litellm/package.nix
> @@ -1,9 +1,14 @@
> [...]
> +      mcp = self.mcp_2;
> +    }
> +  );
> +  litellm = pythonPackages.litellm;
>  in
> -python3Packages.toPythonApplication (
> +pythonPackages.toPythonApplication (
>    litellm.overridePythonAttrs (oldAttrs: {

Can we combine these two?
