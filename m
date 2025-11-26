From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.langchain-core: 1.0.7 -> 1.1.0; python3Packages.langchain-tests: 1.0.1 -> 1.0.2; python3Packages.anthropic: 0.71.0 -> 0.75.0; python3Packages.langchain-anthropic: 1.0.0 -> 1.2.0
Date: Wed, 26 Nov 2025 22:54:45 +0000
Message-ID: <464062.rc2566675289@nixpkgs.nixlore.dev>
In-Reply-To: <464062.rc2566644791@nixpkgs.nixlore.dev>
References: <464062@nixpkgs.nixlore.dev> <464062.rc2566644791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464062#discussion_r2566675289
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-tests/default.nix b/pkgs/development/python-modules/langchain-tests/default.nix
> @@ -19,6 +19,7 @@
>    pytest,
>  
>    # tests
> +  blockbuster,

blockbuster is not used in the langchain-tests expression, only in the langchain-anthropic expression
