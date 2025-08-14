From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: fix overflowing `fromHexString` tests and example
Date: Thu, 14 Aug 2025 17:07:54 +0000
Message-ID: <433710.c3189217414@nixpkgs.nixlore.dev>
In-Reply-To: <433710@nixpkgs.nixlore.dev>
References: <433710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433710#issuecomment-3189217414
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI disagrees:

```
Error:        error: while parsing TOML: [error] toml::parse_hexadecimal_integer
        --> fromTOML
          |
        1 | v=0x-8000000000000000
          |   ^--- the next token is not an integer
Error: Process completed with exit code 1.
```
