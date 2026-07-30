From: "uaiqop" <uaiqop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordbook: 0.4.0 -> 1.0.0
Date: Thu, 30 Jul 2026 08:55:49 +0000
Message-ID: <544444.rc3681352826@nixpkgs.nixlore.dev>
In-Reply-To: <544444.rc3676980082@nixpkgs.nixlore.dev>
References: <544444@nixpkgs.nixlore.dev> <544444.rc3676980082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544444#discussion_r3681352826
X-GitHub-Login: uaiqop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordbook/package.nix b/pkgs/by-name/wo/wordbook/package.nix
> @@ -1,30 +1,47 @@
> [...]
>    };
>  
> +  wnSrc = fetchFromGitHub {
> +    owner = "mufeedali";
> +    repo = "wn";
> +    rev = "9b51a749ff167a0b0ded55fc5b23448a0e21eb45";
> +    hash = "sha256-Qh2hixZ/tilrLxVcms7hSLBnERRMUJa96ORODn8T9yo=";
> +  };

Added a comment above `wnSrc` explaining where this commit comes from and how to update it.
