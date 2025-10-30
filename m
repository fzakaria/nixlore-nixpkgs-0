From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Thu, 30 Oct 2025 18:23:40 +0000
Message-ID: <452275.c3469436040@nixpkgs.nixlore.dev>
In-Reply-To: <452275@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#issuecomment-3469436040
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmlb Thanks for the review
For completeness this is what `generate_grammars.py --help` prints out now:
```usage: generate_grammars.py [-h] [-o OUTPUT] [-j JOBS] languages_toml

Generate grammar information for Helix editor

positional arguments:
  languages_toml       path to languages.toml from Helix repository

options:
  -h, --help           show this help message and exit
  -o, --output OUTPUT  output JSON file (default: grammars.json)
  -j, --jobs JOBS      number of parallel nurl instances (default: 24)
```

(where obviously the default for `JOBS` depend on your machine)
