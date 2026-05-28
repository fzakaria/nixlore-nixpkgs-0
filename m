From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] factor: refactor deploy to embed image + setting 0.101 as the default packages
Date: Thu, 28 May 2026 04:02:21 +0000
Message-ID: <522173.rc3315277765@nixpkgs.nixlore.dev>
In-Reply-To: <522173.patch.aab43c51c765@nixpkgs.nixlore.dev>
References: <522173@nixpkgs.nixlore.dev> <522173.patch.aab43c51c765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522173#discussion_r3315277765
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/test/hello-world/extra/hello/hello.factor b/pkgs/development/compilers/factor-lang/test/hello-world/extra/hello/hello.factor
> @@ -0,0 +1,16 @@
> [...]
> +USING: command-line combinators io kernel namespaces sequences ;
> +
> +IN: hello
> +
> +: greet ( name -- )
> +    "Hello, " prepend print ;
> +
> +: main ( -- )

I would have used `with-options` from the command line vocab, but that wasn’t present in 0.99… which still needs to be supported.
