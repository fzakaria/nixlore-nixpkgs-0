From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckdb: fix treefmt
Date: Mon, 20 Jul 2026 16:01:58 +0000
Message-ID: <543886.c5024331578@nixpkgs.nixlore.dev>
In-Reply-To: <543886@nixpkgs.nixlore.dev>
References: <543886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543886#issuecomment-5024331578
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh nice, it looks like that does work (i.e. nixfmt is fine with this below). i'll keep that trick in mind <3
```
      HOME="$(mktemp -d)" ${LD_LIBRARY_PATH}="$lib/lib" ./test/unittest ${toString excludes}${
        # helps mitigate the huge amount of logs
        lib.optionalString stdenv.hostPlatform.isx86_64 " >/dev/null"
      }
```
