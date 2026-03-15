From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Sun, 15 Mar 2026 12:57:43 +0000
Message-ID: <478109.rc2936708768@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2867604744@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2867604744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2936708768
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -1296,3 +1371,248 @@ def switch_root(self) -> None:
> [...]
> +            env={},
> +            timeout=timeout,
> +            stdout=subprocess.PIPE,
> +            text=True,
> +        )
> +        return (cp.returncode, cp.stdout)
> +
> +    def _stream_journal(self) -> None:

I re-ran the test a whole lot of time without being able to reproduce this again which is good enough for me to resolve this thread.
