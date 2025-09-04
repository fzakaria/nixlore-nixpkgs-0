From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tabby-terminal: init at 1.0.230
Date: Thu, 04 Sep 2025 13:32:26 +0000
Message-ID: <439818.rc2322180657@nixpkgs.nixlore.dev>
In-Reply-To: <439818.rc2319939149@nixpkgs.nixlore.dev>
References: <439818@nixpkgs.nixlore.dev> <439818.rc2319939149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439818#discussion_r2322180657
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
> @@ -0,0 +1,210 @@
> [...]
> +  version = "1.0.227";
> +
> +  src = fetchFromGitHub {
> +    owner = "Eugeny";
> +    repo = "tabby";
> +    tag = "v${version}";
> +    hash = "sha256-M9i8q6cDT6XqIFG0G+kkXMlxlEmAsGPZv01/7/q89cw=";
> +    leaveDotGit = true;

Thanks for the pointer! I'll figure it out.
