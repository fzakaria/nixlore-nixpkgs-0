From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-doc2readme: init at 0.7.3
Date: Fri, 31 Oct 2025 16:14:05 +0000
Message-ID: <431108.rc2481971981@nixpkgs.nixlore.dev>
In-Reply-To: <431108.patch.0132554da70b@nixpkgs.nixlore.dev>
References: <431108@nixpkgs.nixlore.dev> <431108.patch.0132554da70b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431108#discussion_r2481971981
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-doc2readme/package.nix b/pkgs/by-name/ca/cargo-doc2readme/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    owner = "msrd0";
> +    repo = "cargo-doc2readme";
> +    tag = finalAttrs.version;
> +    hash = "sha256-9LIsidrs/uyc0e8AdyAfBVLXNUXQlphhM/pbblzAtZo=";
> +  };
> +
> +  cargoHash = "sha256-dhieV4hEuHEGY2GQBE8aJ+9DQFfNng4QZYp4zwP+r1U=";
> +

**note (non-blocking)**:

It seems upstream introduced [shell completions](https://codeberg.org/msrd0/cargo-doc2readme/pulls/527) in version 0.6.3.
Please consider supporting them when updating to 0.6.3 or later.
