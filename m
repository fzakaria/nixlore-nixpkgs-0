From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spotdl: 4.4.4 -> 4.5.0
Date: Mon, 18 May 2026 16:03:36 +0000
Message-ID: <521452.rc3260333143@nixpkgs.nixlore.dev>
In-Reply-To: <521452.patch.5d889bec9ddf@nixpkgs.nixlore.dev>
References: <521452@nixpkgs.nixlore.dev> <521452.patch.5d889bec9ddf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521452#discussion_r3260333143
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/readerwriterlock/default.nix b/pkgs/development/python-modules/readerwriterlock/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    unittestCheckHook
> +  ];
> +
> +  unittestFlags = [ "tests" ];
> +
> +  # RuntimeError: There is no current event loop in thread 'MainThread'.

Just to make sure: the tests are not compatible, not the library itself?
