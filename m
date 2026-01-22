From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awsdac: init at 0.22.4
Date: Thu, 22 Jan 2026 18:38:05 +0000
Message-ID: <482241.rc2718130103@nixpkgs.nixlore.dev>
In-Reply-To: <482241.patch.19ef8d93d3c6@nixpkgs.nixlore.dev>
References: <482241@nixpkgs.nixlore.dev> <482241.patch.19ef8d93d3c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482241#discussion_r2718130103
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awsdac/package.nix b/pkgs/by-name/aw/awsdac/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  subPackages = [ "cmd/awsdac" ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${version}"
> +  ];
> +

add a versionCheckHook please

https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/versionCheckHook.section.md
