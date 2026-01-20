From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stalwart-mail: rename to stalwart; nixos/stalwart-mail: move to stalwart
Date: Tue, 20 Jan 2026 04:32:16 +0000
Message-ID: <481815.rc2706718725@nixpkgs.nixlore.dev>
In-Reply-To: <481815.patch.12c3b561df35@nixpkgs.nixlore.dev>
References: <481815@nixpkgs.nixlore.dev> <481815.patch.12c3b561df35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481815#discussion_r2706718725
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart.nix b/nixos/modules/services/mail/stalwart.nix
> @@ -21,25 +21,30 @@ let
> [...]
>      };
>  
>      settings = lib.mkOption {
>        inherit (configFormat) type;
>        default = { };
>        description = ''
> -        Configuration options for the Stalwart email server.
> +        Configuration options for the Stalwart collaboration and e-mail server.

```suggestion
        Configuration options for the Stalwart server.
```

Nit: How about let's preempt any future scope increases and just do this?
