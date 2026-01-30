From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogcli: init at 0.9.0
Date: Fri, 30 Jan 2026 18:18:12 +0000
Message-ID: <484949.rc2747441541@nixpkgs.nixlore.dev>
In-Reply-To: <484949.patch.7cee49a4f73d@nixpkgs.nixlore.dev>
References: <484949@nixpkgs.nixlore.dev> <484949.patch.7cee49a4f73d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484949#discussion_r2747441541
X-GitHub-Login: ethancedwards8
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

can you add a versionCheckHook?
