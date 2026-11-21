From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.13.0 -> 3.0.1
Date: Sat, 21 Nov 2026 20:20:03 +0000
Message-ID: <590890.rc4654789020@nixpkgs.nixlore.dev>
In-Reply-To: <590890.rc4654769342@nixpkgs.nixlore.dev>
References: <590890@nixpkgs.nixlore.dev> <590890.rc4654769342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590890#discussion_r4654789020
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/aurral.nix b/nixos/tests/aurral.nix
> @@ -25,5 +25,13 @@
>      machine.wait_for_open_port(3001)
>  
>      machine.succeed('curl --fail http://localhost:3001/api/health')
> +
> +    with subtest("Reaps orphaned download and plugin processes"):

You are right, just removed it as well.
