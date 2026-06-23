From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] koito: init at 0.3.2, nixos/koito: init module
Date: Tue, 23 Jun 2026 10:44:10 +0000
Message-ID: <529576.rc3459036502@nixpkgs.nixlore.dev>
In-Reply-To: <529576.patch.25851326c15e@nixpkgs.nixlore.dev>
References: <529576@nixpkgs.nixlore.dev> <529576.patch.25851326c15e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529576#discussion_r3459036502
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/koito.nix b/nixos/modules/services/web-apps/koito.nix
> @@ -0,0 +1,138 @@
> [...]
> +            default = "127.0.0.1";
> +            example = "0.0.0.0";
> +            description = "The IP address to bind the Koito server to.";
> +          };
> +          KOITO_LISTEN_PORT = mkOption {
> +            type = types.port;
> +            default = 4110;
> +            apply = toString;

we toString here. only to later toInt. maybe we can do something better
```suggestion
```
