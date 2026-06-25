From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freescout: init at 1.8.225
Date: Thu, 25 Jun 2026 16:11:41 +0000
Message-ID: <535307.rc3475885794@nixpkgs.nixlore.dev>
In-Reply-To: <535307.patch.6814d230d792@nixpkgs.nixlore.dev>
References: <535307@nixpkgs.nixlore.dev> <535307.patch.6814d230d792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535307#discussion_r3475885794
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freescout/package.nix b/pkgs/by-name/fr/freescout/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  preferLocalBuild = true;
> +  pname = "freescout";
> +  version = "1.8.225";
> +
> +  src = fetchFromGitHub {
> +    owner = "freescout-help-desk";
> +    repo = pname;
> +    rev = version;

Please use tag
