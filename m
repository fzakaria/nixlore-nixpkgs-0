From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] home-assistant: 2026.9.4 -> 2026.10.0
Date: Thu, 08 Oct 2026 14:44:08 +0000
Message-ID: <571402.rc4220408222@nixpkgs.nixlore.dev>
In-Reply-To: <571402.rc4220291445@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev> <571402.rc4220291445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402#discussion_r4220408222
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/godevccu/package.nix b/pkgs/by-name/go/godevccu/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    repo = "godevccu";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-lf7xCnUIUTsh23S5LYvyD4QxZ3VmpJsCDlog5dhOuYs=";
> +  };
> +
> +  vendorHash = null;
> +
> +  ldflags = [ "-s" ];

I just used nix-init
