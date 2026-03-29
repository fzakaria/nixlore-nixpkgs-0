From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sirial: init at 1.1.1
Date: Sun, 29 Mar 2026 20:37:37 +0000
Message-ID: <501682.rc3006740763@nixpkgs.nixlore.dev>
In-Reply-To: <501682.patch.3215f10fc226@nixpkgs.nixlore.dev>
References: <501682@nixpkgs.nixlore.dev> <501682.patch.3215f10fc226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501682#discussion_r3006740763
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sirial/package.nix b/pkgs/by-name/si/sirial/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "tiagolr";
> +    repo = "sirial";
> +    tag = "v${finalAttrs.version}";
> +    # fetchSubmodules = true;
> +    hash = "sha256-Mx+DzNaj+oS9piQvBgMVMJl3+ZVg8NjJkh/WU/fMZ7r=";
> +  };
> +

ofborg says there is a hash mismatch. Did you mean to uncomment `fetchSubmodules`?
