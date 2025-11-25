From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libssc: init at 0.2.2
Date: Tue, 25 Nov 2025 15:46:43 +0000
Message-ID: <462230.rc2560505510@nixpkgs.nixlore.dev>
In-Reply-To: <462230.rc2557369008@nixpkgs.nixlore.dev>
References: <462230@nixpkgs.nixlore.dev> <462230.rc2557369008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462230#discussion_r2560505510
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libssc/package.nix b/pkgs/by-name/li/libssc/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "DylanVanAssche";
> +    repo = "libssc";
> +    rev = "v${version}";
> +    hash = "sha256-ULENnq2MDbA5s0LPB2/Xlx6OatWYlxXF60s1GPGkhlE=";
> +    fetchSubmodules = true;

Turns out we don't even need to fetch submodules as it still builds fine
