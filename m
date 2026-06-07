From: "Rignchen" <Rignchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] worm-hole: init at 4.1.1
Date: Sun, 07 Jun 2026 13:50:27 +0000
Message-ID: <528166.rc3369453262@nixpkgs.nixlore.dev>
In-Reply-To: <528166.rc3367970793@nixpkgs.nixlore.dev>
References: <528166@nixpkgs.nixlore.dev> <528166.rc3367970793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528166#discussion_r3369453262
X-GitHub-Login: Rignchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/worm-hole/package.nix b/pkgs/by-name/wo/worm-hole/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-Yo/vAO4rCPNKmVT8cxO7VjBvr3M8iYxPQanlJVc+e3E=";
> +
> +  meta = {
> +    description = "CLI tool to easily jump between directories";
> +    homepage = "https://gitlab.com/Rignchen/worm_hole";
> +    changelog = "https://gitlab.com/Rignchen/worm_hole/-/releases/v${finalAttrs.version}";

I was sure to have tested that in the past, and thought it was the name of the commit not the tag, I was apparently wrong, thanks for pointing it out
