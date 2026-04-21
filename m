From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] less-unstable: init at 712
Date: Tue, 21 Apr 2026 04:46:24 +0000
Message-ID: <510218.rc3115080159@nixpkgs.nixlore.dev>
In-Reply-To: <510218.rc3093577583@nixpkgs.nixlore.dev>
References: <510218@nixpkgs.nixlore.dev> <510218.rc3093577583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510218#discussion_r3115080159
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/less-unstable/package.nix b/pkgs/by-name/le/less-unstable/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  version = "696";
> +
> +  src = fetchFromGitHub {
> +    owner = "gwsw";
> +    repo = "less";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-//et0thRbNtzlIcZEKx0if33MKIZ+jEjdUHxpaJkTWo=";
> +  };

The tarball isn't always the latest tag, that's why I created this.
