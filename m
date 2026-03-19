From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] context7: init at 2.0.2
Date: Thu, 19 Mar 2026 07:21:01 +0000
Message-ID: <476304.rc2958287157@nixpkgs.nixlore.dev>
In-Reply-To: <476304.r3973274697@nixpkgs.nixlore.dev>
References: <476304@nixpkgs.nixlore.dev> <476304.r3973274697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476304#discussion_r2958287157
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/context7/package.nix b/pkgs/by-name/co/context7/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    ];
> +  };
> +
> +  meta = {
> +    description = "MCP Server for up-to-date code documentation for LLMs and AI code editors";
> +    homepage = "https://context7.com/";
> +    license = lib.licenses.mit;
> +    platforms = [ "x86_64-linux" ];

I believe this package is not limited to x86_64-linux
