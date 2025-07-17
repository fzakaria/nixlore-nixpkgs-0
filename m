From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcping-rs: init at 1.2.18
Date: Thu, 17 Jul 2025 01:52:56 +0000
Message-ID: <425909.rc2211971729@nixpkgs.nixlore.dev>
In-Reply-To: <425909.rc2211625808@nixpkgs.nixlore.dev>
References: <425909@nixpkgs.nixlore.dev> <425909.rc2211625808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425909#discussion_r2211971729
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tc/tcping-rs/package.nix b/pkgs/by-name/tc/tcping-rs/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = pname;
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-G9LZ9XlIl/JYji/GgznQnIbnV83qi9kZqCkaZJ0kENI=";
> +  };
> +
> +  cargoHash = "sha256-INbXvNfn3vmXzZgaDUwl1wgbQ2wVQcCP0ZV2dpZedQY=";
> +
> +  doCheck = false;

Or disable specific tests instead of all of them
