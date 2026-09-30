From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.fastmcp: 3.4.7 -> 4.0.2; python3Packages.fastmcp-tasks: init at 4.0.2; mcp-nixos: 3.0.1 -> 3.1.0
Date: Wed, 30 Sep 2026 12:15:27 +0000
Message-ID: <560102.rc4144448940@nixpkgs.nixlore.dev>
In-Reply-To: <560102.patch.f67bc5b86d07@nixpkgs.nixlore.dev>
References: <560102@nixpkgs.nixlore.dev> <560102.patch.f67bc5b86d07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560102#discussion_r4144448940
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
> @@ -128,6 +118,9 @@ buildPythonPackage (finalAttrs: {
>      # AssertionError: assert 'INFO' == 'DEBUG'
>      "test_temporary_settings"
>  
> +    # Upstream pins pydantic-monty==0.0.18; error propagation differs on 0.0.17

Can we bump that patch release instead?
