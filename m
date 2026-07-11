From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services: add some generalization options
Date: Sat, 11 Jul 2026 15:14:51 +0000
Message-ID: <535695.rc3564452216@nixpkgs.nixlore.dev>
In-Reply-To: <535695.rc3564390701@nixpkgs.nixlore.dev>
References: <535695@nixpkgs.nixlore.dev> <535695.rc3564390701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535695#discussion_r3564452216
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/service.nix b/lib/services/service.nix
> @@ -49,6 +50,53 @@ in
> [...]
> +        description = ''
> +          Command used for reloading in the underlying service manager to reload.
> +        '';
> +      };
>      };
> +
> +    notificationProtocol = mkOption {
> +      type = types.listOf (

i agree with @KiaraGrouwstra in that we should aim for this - i just didn't want to hold up progress. 

i think @roberth said he had some thoughts about this
