From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hydroxide: init module
Date: Thu, 09 Oct 2025 06:26:17 +0000
Message-ID: <444924.rc2415692707@nixpkgs.nixlore.dev>
In-Reply-To: <444924.patch.b37f3402501d@nixpkgs.nixlore.dev>
References: <444924@nixpkgs.nixlore.dev> <444924.patch.b37f3402501d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444924#discussion_r2415692707
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/hydroxide.nix b/nixos/modules/services/mail/hydroxide.nix
> @@ -0,0 +1,236 @@
> [...]
> +        };
> +        host = mkOption {
> +          type = types.str;
> +          default = "127.0.0.1";
> +          description = "Allowed SMTP email hostname on which hydroxide listens";
> +        };
> +        port = mkOption {
> +          type = types.int;

```suggestion
          type = types.port;
```
