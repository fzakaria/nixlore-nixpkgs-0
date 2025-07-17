From: "heitorPB" <heitorPB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcping-rs: init at 1.2.18
Date: Thu, 17 Jul 2025 12:58:21 +0000
Message-ID: <425909.rc2213279309@nixpkgs.nixlore.dev>
In-Reply-To: <425909.rc2211625808@nixpkgs.nixlore.dev>
References: <425909@nixpkgs.nixlore.dev> <425909.rc2211625808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425909#discussion_r2213279309
X-GitHub-Login: heitorPB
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

How can I disable a specific test? I couldn't find an example.
