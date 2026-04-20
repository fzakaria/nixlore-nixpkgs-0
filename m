From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hickory-dns: Enable systemd and prometheus-metrics features
Date: Mon, 20 Apr 2026 15:45:32 +0000
Message-ID: <511575.rc3111898057@nixpkgs.nixlore.dev>
In-Reply-To: <511575.patch.c4561094b86e@nixpkgs.nixlore.dev>
References: <511575@nixpkgs.nixlore.dev> <511575.patch.c4561094b86e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511575#discussion_r3111898057
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hickory-dns.nix b/nixos/tests/hickory-dns.nix
> @@ -0,0 +1,270 @@
> [...]
> +
> +
> +      def resolve_query(
> +          machine,
> +          host: str,
> +          query_type: str,
> +          name: str,
> +          expected: typing.Optional[str] = None,

```suggestion
          expected: str,
```

this is never called with `expected = None` AFAICT.
