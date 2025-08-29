From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go-pray: init at 0.1.13
Date: Fri, 29 Aug 2025 18:53:34 +0000
Message-ID: <438249.rc2310876908@nixpkgs.nixlore.dev>
In-Reply-To: <438249.patch.f24dc4fb6cc8@nixpkgs.nixlore.dev>
References: <438249@nixpkgs.nixlore.dev> <438249.patch.f24dc4fb6cc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438249#discussion_r2310876908
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-pray/package.nix b/pkgs/by-name/go/go-pray/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "0xzer0x";
> +    repo = "go-pray";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-wwTAwiO1XONxd6NPXKjzu5B7R211xAgBGPPAvQwOp8I=";
> +    # NOTE: Required for setting version commit and build time
> +    leaveDotGit = true;

What's the added value of having the commit hash? Because we try to avoid doing this unless really required.
