From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckdb-odbc: init at 1.5.5.0
Date: Thu, 13 Aug 2026 07:14:30 +0000
Message-ID: <552148.rc3773209256@nixpkgs.nixlore.dev>
In-Reply-To: <552148.patch.4efc182c096d@nixpkgs.nixlore.dev>
References: <552148@nixpkgs.nixlore.dev> <552148.patch.4efc182c096d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552148#discussion_r3773209256
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duckdb-odbc/package.nix b/pkgs/by-name/du/duckdb-odbc/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  pname = "duckdb-odbc";
> +  version = "1.5.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "duckdb";
> +    repo = "duckdb-odbc";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-uh4Jle/gbHyd4rUfoyW0u35fx9dcvEEzTg8QnuHdiwY=";

```sh
$ nix-prefetch-url --unpack https://github.com/duckdb/duckdb-odbc/archive/refs/tags/v1.5.5.0.tar.gz
01lbvphrw40g9qrl3g2wsz3myzmvnhjs67xmwafpqv70xyahj7ms
$ nix hash convert --hash-algo sha256 --to sri 01lbvphrw40g9qrl3g2wsz3myzmvnhjs67xmwafpqv70xyahj7ms
sha256-uh4Jle/gbHyd4rUfoyW0u35fx9dcvEEzTg8QnuHdiwY=
```
