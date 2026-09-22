From: "fabiob" <fabiob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/_1password-gui: add 1Password Environments MCP server support
Date: Tue, 22 Sep 2026 17:00:42 +0000
Message-ID: <565408.rc4074241725@nixpkgs.nixlore.dev>
In-Reply-To: <565408.rc4065029771@nixpkgs.nixlore.dev>
References: <565408@nixpkgs.nixlore.dev> <565408.rc4065029771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565408#discussion_r4074241725
X-GitHub-Login: fabiob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/_1password-gui.nix b/nixos/modules/programs/_1password-gui.nix
> @@ -54,6 +64,14 @@ in
>          setuid = false;
>          setgid = true;
>        };
> +      "1password-mcp" = {
> +        source = "${cfg.package}/share/1password/1password-mcp";

Thanks, will fix it!
