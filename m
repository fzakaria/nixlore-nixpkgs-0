From: "chansuke" <chansuke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogcli: init at 0.9.0
Date: Sat, 31 Jan 2026 03:16:22 +0000
Message-ID: <484949.rc2748783000@nixpkgs.nixlore.dev>
In-Reply-To: <484949.rc2747441541@nixpkgs.nixlore.dev>
References: <484949@nixpkgs.nixlore.dev> <484949.rc2747441541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484949#discussion_r2748783000
X-GitHub-Login: chansuke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gogcli/package.nix b/pkgs/by-name/go/gogcli/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  subPackages = [ "cmd/gog" ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +

thank you for your review!
