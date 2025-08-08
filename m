From: "abiriadev" <abiriadev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-linguist: fix gem extension build warnings
Date: Fri, 08 Aug 2025 05:12:42 +0000
Message-ID: <431923.c3166599953@nixpkgs.nixlore.dev>
In-Reply-To: <431923@nixpkgs.nixlore.dev>
References: <431923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431923#issuecomment-3166599953
X-GitHub-Login: abiriadev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test:
```sh
nix run github:nixos/nixpkgs/1277ecfcaa8e6e2226d417781f443c8f6deaf55b#github-linguist -- --help
```
It shouldn't print any warnings for missing extensions.
```
Linguist v9.1.0
Detect language type and determine language breakdown for a given Git repository.

Usage: linguist <path>
       linguist <path> [--rev REV] [--tree-size] [--breakdown] [--json]
       linguist [--rev REV] [--tree-size] [--breakdown] [--json]
    -b, --breakdown                  Analyze entire repository and display detailed usage statistics
    -j, --json                       Output results as JSON
    -r, --rev REV                    Analyze specific git revision
                                     defaults to HEAD, see gitrevisions(1) for alternatives
    -t, --tree-size=NUMBER           Maximum number of files scanned to detect languages (default: 100000)
    -h, --help                       Display a short usage summary, then exit
```
