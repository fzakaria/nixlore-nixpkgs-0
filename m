From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hongdown: init at 0.3.2
Date: Thu, 15 Jan 2026 08:48:15 +0000
Message-ID: <478761.r3664498758@nixpkgs.nixlore.dev>
In-Reply-To: <478761@nixpkgs.nixlore.dev>
References: <478761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478761#pullrequestreview-3664498758
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM
```console
$ nix shell github:MathisWellmann/nixpkgs#hongdown -c hongdown --help
A Markdown formatter that enforces Hong Minhee's Markdown style conventions

Usage: hongdown [OPTIONS] [FILE]...

Arguments:
  [FILE]...  Input file(s) to format. Use `-` to read from stdin

Options:
  -w, --write                    Write formatted output back to the input file(s)
  -c, --check                    Check if files are already formatted (exit 1 if not)
  -d, --diff                     Show a diff of formatting changes
      --stdin                    Read input from stdin (alternative to using `-` as filename)
      --line-width <LINE_WIDTH>  Line width for wrapping (overrides config file)
      --config <FILE>            Path to configuration file
  -h, --help                     Print help
  -V, --version                  Print version
  ```

Reviewed-by: daniel-fahey <daniel-fahey@users.noreply.github.com>
