From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u2c: init at 2.25
Date: Sun, 29 Nov 2026 19:36:41 +0000
Message-ID: <595085.rc4732848124@nixpkgs.nixlore.dev>
In-Reply-To: <595085.patch.ec2c4f43ca6e@nixpkgs.nixlore.dev>
References: <595085@nixpkgs.nixlore.dev> <595085.patch.ec2c4f43ca6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595085#discussion_r4732848124
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/u2/u2c/package.nix b/pkgs/by-name/u2/u2c/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  version = "2.25";
> +
> +  src = fetchFromGitHub {
> +    owner = "9001";
> +    repo = "copyparty";
> +    rev = "5a2d8e02137078eb97b0268c73ca8665307e1497";
> +    hash = "sha256-lyhyE184BmQ1VvTeTAa6BCbxH2/45YCaNUqGs6V1AjQ=";
> +  };

My first thought was "why not just use `copyparty.src`?" but now I see, u2c basically has its own versioning. You should add a comment about that. Also explains why the custom update script is needed.
