From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyrsistent: 0.20.0 -> 0.21.0
Date: Fri, 20 Mar 2026 10:02:38 +0000
Message-ID: <489128.rc2964905298@nixpkgs.nixlore.dev>
In-Reply-To: <489128.patch.fb853a30fcd9@nixpkgs.nixlore.dev>
References: <489128@nixpkgs.nixlore.dev> <489128.patch.fb853a30fcd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489128#discussion_r2964905298
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrsistent/default.nix b/pkgs/development/python-modules/pyrsistent/default.nix
> @@ -1,29 +1,32 @@
> [...]
> -  nativeBuildInputs = [ setuptools ];
> +  build-system = [ setuptools ];
>  
> -  propagatedBuildInputs = [ six ];
> +  dependencies = [
> +    six
> +    typing-extensions
> +  ];

The package does not declare any dependencies. Are we sure these are required?
