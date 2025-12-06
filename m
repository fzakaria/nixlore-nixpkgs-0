From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wg-ddns: init at 1.3
Date: Sat, 06 Dec 2025 03:48:29 +0000
Message-ID: <463375.rc2594486615@nixpkgs.nixlore.dev>
In-Reply-To: <463375.patch.309590a0f491@nixpkgs.nixlore.dev>
References: <463375@nixpkgs.nixlore.dev> <463375.patch.309590a0f491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463375#discussion_r2594486615
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wg/wg-ddns/package.nix b/pkgs/by-name/wg/wg-ddns/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-VfSLrWuvJF4XwAW2BQGxh+3v9RiWmPdysw/nIdt2A9M=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];

This is unnecessary as stdenv strips the resulting binary by default.
