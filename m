From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdht: init at 0.28
Date: Wed, 30 Sep 2026 12:09:04 +0000
Message-ID: <568362.rc4144397051@nixpkgs.nixlore.dev>
In-Reply-To: <568362.rc4144345786@nixpkgs.nixlore.dev>
References: <568362@nixpkgs.nixlore.dev> <568362.rc4144345786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568362#discussion_r4144397051
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libdht/package.nix b/pkgs/by-name/li/libdht/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    repo = "dht";
> +    tag = "dht-" + finalAttrs.version;
> +    hash = "sha256-ThatRVb+ykOvYbpEj7gr9iDbQKE2BSBAChEb5EqH9Fc=";
> +  };
> +
> +  strictDeps = true;
> +
> +  # jech/dht ships a Makefile that builds a test binary, not a

How about "Upstream" instead of "The source"?
