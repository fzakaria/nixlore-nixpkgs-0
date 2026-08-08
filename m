From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wrappers: verify that capabilities strings are valid
Date: Sat, 08 Aug 2026 11:28:17 +0000
Message-ID: <502310.rc3740581436@nixpkgs.nixlore.dev>
In-Reply-To: <502310.rc3657425651@nixpkgs.nixlore.dev>
References: <502310@nixpkgs.nixlore.dev> <502310.rc3657425651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502310#discussion_r3740581436
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcap-text-verifier/src/Makefile b/pkgs/by-name/li/libcap-text-verifier/src/Makefile
> @@ -0,0 +1,15 @@
> +.PHONY: all check install
> +
> +LDFLAGS = -lcap
> +
> +all: libcap-text-verifier
> +
> +libcap-text-verifier: main.c
> +	$(CC) $(CFLAGS) -Wall -Wextra -Werror -fsanitize=address -o $@ $< $(LDFLAGS)

:+1: done!
