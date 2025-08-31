From: "M0ustach3" <M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/memos: init module
Date: Sun, 31 Aug 2025 10:23:52 +0000
Message-ID: <426687.rc2312392058@nixpkgs.nixlore.dev>
In-Reply-To: <426687.rc2312034070@nixpkgs.nixlore.dev>
References: <426687@nixpkgs.nixlore.dev> <426687.rc2312034070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426687#discussion_r2312392058
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/memos.nix b/nixos/modules/services/misc/memos.nix
> @@ -0,0 +1,197 @@
> [...]
> +        By default, generated from {option}`services.memos.settings`.
> +        :::
> +      '';
> +      example = "/var/lib/memos/memos.env";
> +      default = envFileFormat.generate "memos.env" cfg.settings;
> +      defaultText = ''
> +        generated from {option}`services.memos.settings`
> +      '';

Nice ! Did not know this, I'm still not fluent in Nix option documentation and how It is rendered in the final docs. Thanks for clarifying
