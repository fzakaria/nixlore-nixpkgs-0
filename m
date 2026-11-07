From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.12.0 -> 2.13.0
Date: Sat, 07 Nov 2026 18:40:11 +0000
Message-ID: <583128.rc4503253769@nixpkgs.nixlore.dev>
In-Reply-To: <583128.rc4498955704@nixpkgs.nixlore.dev>
References: <583128@nixpkgs.nixlore.dev> <583128.rc4498955704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583128#discussion_r4503253769
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/aurral.nix b/nixos/tests/aurral.nix
> @@ -25,5 +25,20 @@
>      machine.wait_for_open_port(3001)
>  
>      machine.succeed('curl --fail http://localhost:3001/api/health')
> +
> +    with subtest("Restarts after a restore-style shutdown"):

Short heads up @booxter I will be off for a couple weeks and have no chance to change this PR. In case you consider this one not critical, you can approve and I can follow this up with my next PR. 

I am running right now Aurral 2.10 since the 2.12 is having multiple issues I hope will be working more smooth with this PR.
