From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jaspr_cli: init at 0.23.0
Date: Mon, 20 Apr 2026 23:47:55 +0000
Message-ID: <491081.rc3114254794@nixpkgs.nixlore.dev>
In-Reply-To: <491081.rc3114239144@nixpkgs.nixlore.dev>
References: <491081@nixpkgs.nixlore.dev> <491081.rc3114239144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491081#discussion_r3114254794
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jaspr_cli/package.nix b/pkgs/by-name/ja/jaspr_cli/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  yq-go,
> +  testers,
> +  jaspr_cli,
> +}:
> +buildDartApplication rec {
> +  pname = "jaspr_cli";
> +  version = "0.23.0";
> +

Done, thank you.
