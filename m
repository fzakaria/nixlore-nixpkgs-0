From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Thu, 08 Jan 2026 15:52:00 +0000
Message-ID: <478109.rc2672906264@nixpkgs.nixlore.dev>
In-Reply-To: <478109.patch.8c8bf9b0903d@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.patch.8c8bf9b0903d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2672906264
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/__init__.py b/nixos/lib/test-driver/src/test_driver/__init__.py
> @@ -16,7 +16,7 @@
>  
>  
>  class EnvDefault(argparse.Action):
> -    """An argpars Action that takes values from the specified
> +    """An argparse Action that takes values from the specified

The comment contains "argpars" which should be "argparse".
